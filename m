From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Tue, 18 Mar 2025 17:33:18 +0000
Message-ID: <390984.rc2001602922@nixpkgs.nixlore.dev>
In-Reply-To: <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2001602922
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -46,13 +57,20 @@ lib.makeExtensible (self: {
> [...]
> +      rev = "670a3bcd17a46883c71cf07dd313fcd0dff4be9d";
> +      hash = "sha256-hSY7FhpPL4poOY1/gqk7oLNgQ7KA/MJqx50xOLIP0QA=";
> +    };
> +    pluginOverrides = {
> +      _typing = {
> +        enable = true;
> +        builtin = true;
> +      };

Hmm Maybe we should have a mechanism for enabling /disabling by default plugins depending on the version. I'm pretty sure I did something like that in the past in a certain state of stable v.s unstable. I _think_, that with this implementation, a `beets-unstable` user that is only interesting in adding / removing a few specific plugins, will also disable this plugin, but I'm not sure.
