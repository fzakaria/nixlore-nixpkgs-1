From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.hcl: init at 0.104.1
Date: Fri, 06 Jun 2025 12:12:38 +0000
Message-ID: <414407.rc2132082695@nixpkgs.nixlore.dev>
In-Reply-To: <414407.patch.cc43028aa6ec@nixpkgs.nixlore.dev>
References: <414407@nixpkgs.nixlore.dev> <414407.patch.cc43028aa6ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414407#discussion_r2132082695
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nushell_plugin_hcl";
> +  version = "0.104.1";
> +
> +  src = fetchFromGitHub {
> +    repo = "nu_plugin_hcl";
> +    owner = "Yethal";
> +    rev = version;

```suggestion
    tag = version;
```
This is the preferred way to fetch tagged releases, it avoids accidentally fetching a branch of the same name.
