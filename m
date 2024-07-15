From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Mon, 15 Jul 2024 15:38:23 +0000
Message-ID: <327063.c2228800322@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2228800322
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Eventually, the way I'd like this to work would be that we have deduplication as well — some big file that defines every version of a Cargo package required for Nixpkgs

Thinking from first-principle, it seems the way this _should_ work is that nixpkgs should define a _sub_set of crates.io packages use that set as a registry for cargo:

```toml
[source.crates-io]
replace-with = "nixpkgs-flavored-crates.io"

[registries.nixpkgs-flavored-crates-io]
index = "/nix/store/..."
```

* https://doc.rust-lang.org/cargo/reference/source-replacement.html#configuration
* https://doc.rust-lang.org/cargo/reference/config.html#registries

So, when building a Rust project, upstream Cargo.lock is ignored, and instead a new Cargo.lock is generated, based on nixpkgs crates.io registry replacement. 

The problems here:

* now nixpkgs is on the hook for updating every Rust library, as opposed to just the leaf applciations. Automation is mandatory here.
* Every Rust application would then depend on this registry. So, updating a library which _isn't_ use by an app would cause the change of inputs and, conversely,  a rebuild of the app. Ideally, this is solved with content-addressable derivation, such that we only check that the generated Cargo.lock stays the same, even if the the registry as a whole changed, and then skip busting the hashes for the application. 
* Then, there's a philosophical question whether we should package stuff as upstream intended it, or whether we as a distribution should unify dependencies across everything we package.
