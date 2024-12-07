From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sat, 07 Dec 2024 22:57:06 +0000
Message-ID: <362844.c2525335319@nixpkgs.nixlore.dev>
In-Reply-To: <362844@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#issuecomment-2525335319
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks good. FWIW I did this in [sql](https://github.com/NixOS/nixpkgs/commit/a88a29b3f76f7d1de5725dcb981ae96f60be8c30) and added stats [ex1](https://github.com/paparodeo/nixpkgs/actions/runs/12214199236), [ex2](https://github.com/paparodeo/nixpkgs/actions/runs/12214197953), [ex3](https://github.com/paparodeo/nixpkgs/actions/runs/12214195727), [ex4](https://github.com/paparodeo/nixpkgs/actions/runs/12214188278).
>
> Oh wow, this looks fancy ! Would you prefer that we have your implementation instead of mine ? The motivation behind this PR is to later be able to add more information in the json (i.e. what to rebuild for each platform).

It is up to the CI team tho I get the impression that a nix implementation is preferred. I find duckdb is pretty handy to query json files but am not sure how others feel about sql.

the sql implementation emits a json file which can be use to query what to build for each platform. eg:
```
$ jq -r '.[]|select(.action != "remove")| [.machine + "-" + .os, .attr]|@tsv' < changed.json |head
aarch64-darwin  _64gram
x86_64-darwin   _64gram
aarch64-darwin  bolt_19
aarch64-linux   bolt_19
x86_64-darwin   bolt_19
x86_64-linux    bolt_19
aarch64-darwin  bpf-linker
aarch64-linux   bpf-linker
x86_64-darwin   bpf-linker
x86_64-linux    bpf-linker
```
>
> > I think the rebuilds should be done by paths rather than attributes given there is a many to one mapping of attrs to paths. ofborg will treat a new for platform path as a new package (it gets the new package label).
>
> It is kind of already the case no ? Here are the definitions I went with. Note: By "item" I mean a tuple (platform, name) (ex: `python312Packages.torch.x86_64-linux`).
>
> * **added:** any item that was not present before and now exists.
> * **removed:** any item that was present before and is not anymore.
> * **changed:** any item that was present before and is still there but which _value_ has changed. By _value_, I mean its set of out-paths.
>
> At this stage, `tinymist.x86_64-linux` could be changed, while `tinymist.x86_64-darwin` removed and `tinymist.aarch64-darwin` added.
>
> Now, where this gets slightly tricky is that we don't report those affected _items_ directly but only their names. I.e. we need to get rid of the platform. While in most cases, a single name will only end up in a single category, our (artificial) example of `tinymist` is hard to categorize. Currently, the implementation will extract, for each category (`added`, `removed` and `changed`) the set of package names. This means, that `tinymist` would here be listed in all three categories.
>
> Having said that, this is not too crucial because what really counts is the number of rebuilds. The definition of rebuilds is precise and consensual:
>
> ```
> #rebuilds = |added| + |removed|
> ```
>
> where `added` and `removed` are items sets and are disjoint by construction.

did you mean `#rebuilds = |added| + |changed|`? this double counts as there are some attributes which map to the same path. eg: `llvm_19` `llvmPackages_19.llvm` and `llvmPackages_19.libllvm` are all the same package and should only be counted as 1 rebuild but I believe that this PR will count it as 3.

can see the many to 1 mapping when looking at the output of a llvm-19 upgrade https://github.com/paparodeo/nixpkgs/actions/runs/12214197953
```
$ unzip comparison.zip 
$ duckdb
v1.1.3 19864453f7
Enter ".help" for usage hints.
Connected to a transient in-memory database.
Use ".open FILENAME" to reopen on a persistent database.
D SELECT
    attr,
    count(*) over ( PARTITION BY paths ) AS c,
    format('{}-{}', machine, os) AS target,
    md5(paths::string) AS md5,
  FROM 'changed.json'
  QUALIFY c > 2
  ORDER BY target, paths, attr;
┌────────────────────────────────┬───────┬────────────────┬──────────────────────────────────┐
│              attr              │   c   │     target     │               md5                │
│            varchar             │ int64 │    varchar     │             varchar              │
├────────────────────────────────┼───────┼────────────────┼──────────────────────────────────┤
│ llvmPackages_19.libllvm        │     3 │ aarch64-darwin │ cb679493005b2b6a9b0aa761526f2c76 │
│ llvmPackages_19.llvm           │     3 │ aarch64-darwin │ cb679493005b2b6a9b0aa761526f2c76 │
│ llvm_19                        │     3 │ aarch64-darwin │ cb679493005b2b6a9b0aa761526f2c76 │
│ clang_19                       │     3 │ aarch64-darwin │ 2a8c35d601d4e04e5554cf67c1c4ba64 │
│ llvmPackages_19.clang          │     3 │ aarch64-darwin │ 2a8c35d601d4e04e5554cf67c1c4ba64 │
│ llvmPackages_19.libcxxClang    │     3 │ aarch64-darwin │ 2a8c35d601d4e04e5554cf67c1c4ba64 │
│ clang_19                       │     3 │ aarch64-linux  │ 1862f8c3f5abde44aa4488da5dd9824e │
│ llvmPackages_19.clang          │     3 │ aarch64-linux  │ 1862f8c3f5abde44aa4488da5dd9824e │
│ llvmPackages_19.libstdcxxClang │     3 │ aarch64-linux  │ 1862f8c3f5abde44aa4488da5dd9824e │
│ llvmPackages_19.libllvm        │     3 │ aarch64-linux  │ bc1f129cf02468ed504b13a6a5443259 │
│ llvmPackages_19.llvm           │     3 │ aarch64-linux  │ bc1f129cf02468ed504b13a6a5443259 │
│ llvm_19                        │     3 │ aarch64-linux  │ bc1f129cf02468ed504b13a6a5443259 │
│ clang_19                       │     3 │ x86_64-darwin  │ 48872f71dbcd65d57932fba81972b068 │
│ llvmPackages_19.clang          │     3 │ x86_64-darwin  │ 48872f71dbcd65d57932fba81972b068 │
│ llvmPackages_19.libcxxClang    │     3 │ x86_64-darwin  │ 48872f71dbcd65d57932fba81972b068 │
│ llvmPackages_19.libllvm        │     3 │ x86_64-darwin  │ b18287690eda354205d320f1429a1f44 │
│ llvmPackages_19.llvm           │     3 │ x86_64-darwin  │ b18287690eda354205d320f1429a1f44 │
│ llvm_19                        │     3 │ x86_64-darwin  │ b18287690eda354205d320f1429a1f44 │
│ llvmPackages_19.libllvm        │     3 │ x86_64-linux   │ 40a63b8cf2fac5fbe4a4f3623bb10b52 │
│ llvmPackages_19.llvm           │     3 │ x86_64-linux   │ 40a63b8cf2fac5fbe4a4f3623bb10b52 │
│ llvm_19                        │     3 │ x86_64-linux   │ 40a63b8cf2fac5fbe4a4f3623bb10b52 │
│ clang_19                       │     3 │ x86_64-linux   │ d1a744b78d295a6675f8178ab9b9dcc5 │
│ llvmPackages_19.clang          │     3 │ x86_64-linux   │ d1a744b78d295a6675f8178ab9b9dcc5 │
│ llvmPackages_19.libstdcxxClang │     3 │ x86_64-linux   │ d1a744b78d295a6675f8178ab9b9dcc5 │
├────────────────────────────────┴───────┴────────────────┴──────────────────────────────────┤
│ 24 rows                                                                          4 columns │
└────────────────────────────────────────────────────────────────────────────────────────────┘
```
