From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at v0.8
Date: Mon, 06 Nov 2023 20:17:10 +0000
Message-ID: <265844.rc1383932849@nixpkgs.nixlore.dev>
In-Reply-To: <265844.patch.88fe28623d43@nixpkgs.nixlore.dev>
References: <265844@nixpkgs.nixlore.dev> <265844.patch.88fe28623d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265844#discussion_r1383932849
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tftui/default.nix b/pkgs/applications/networking/cluster/tftui/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  inherit version;
> +  pname = "tftui";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "idoavrah";
> +    repo = "terraform-tui";
> +    rev = "refs/tags/${tag}";

```suggestion
python3.pkgs.buildPythonApplication rec {
  pname = "tftui";
  version = "0.8";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "idoavrah";
    repo = "terraform-tui";
    rev = "v${version}";
```
