From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] llvmPackages_{15,16,17,git}.libcxx: use LIBCXX_CXX_ABI=libcxxabi link flags on darwin
Date: Fri, 12 Jan 2024 17:47:21 +0000
Message-ID: <280518.c1889715247@nixpkgs.nixlore.dev>
In-Reply-To: <280518@nixpkgs.nixlore.dev>
References: <280518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280518#issuecomment-1889715247
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be good to get this backport through. Without it, the nix in 23.11 is segfaulting on older macOS systems when it tries to print missing packages (see also https://github.com/NixOS/nix/issues/9640):

```
$ nix-shell -p ponysay --dry-run
Segmentation fault: 11
```

After applying the patch used here, I can build a Nix that doesn't segfault:
```
$ nix build .#nix --max-jobs 1
Thu Jan 11 2024 22:16:11 --> 
Fri Jan 12 2024 05:47:56 (7h31m)

$ result/bin/nix-shell -p ponysay --dry-run
this path will be fetched (0.80 MiB download, 10.77 MiB unpacked):
  /nix/store/mw0vgxkffr88239a6mv4idwzawsyw6h3-ponysay-unstable-2021-03-27
```
