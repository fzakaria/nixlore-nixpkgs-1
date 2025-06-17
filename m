From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Tue, 17 Jun 2025 21:46:47 +0000
Message-ID: <412029.rc2153224652@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2153224652
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -988,4 +990,174 @@ optionalAttrs allowAliases aliases
> [...]
>        throw "pkgs.formats.xml: Unknown format: ${format}";
>  
> +  # The KDL document language (https://kdl.dev/)
> +  kdl =
> +    {
> +      version,
> +    }:
> +    lib.mkAssert (version == "1.0.0") "json2kdl so far supports only KDL 1.0.0" {

(nitpick?) should this really be a string? i'd imagine it should be an int. `version = 1` || `version = 2` (the latter not being supported right away, and doesn't have to be)

in particular, KDL formally has specs in Semantic Versioning, 1.0.0 and 2.0.0, to signify major/breaking changes clearly, but like, *they don't really have minor changes*. The v1.0.0 spec URL is just [`/spec-v1`](https://kdl.dev/spec-v1/) and in many other places [like here](https://github.com/kdl-org/kdl-rs/blob/439aa63bfc595432e6dc6b0fdd708c364628ab18/src/lib.rs#L108-L115) it's just informally referred to as "kdl v1" and "kdl v2".

moreover, if there are non-breaking non-major version-bumping changes, there's not really any reason for us to distinguish them. like [this thing](https://github.com/kdl-org/kdl/pull/513) might lead to a KDL v2.1.0 down the line, but it's purely additive syntax sugar. the data model is identical and the syntax is backwards-compatible. the reference implementation would still just refer to them as v1 and v2.
