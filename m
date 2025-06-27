From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/filebrowser-quantum: init module
Date: Fri, 27 Jun 2025 04:55:19 +0000
Message-ID: <420300.rc2170779352@nixpkgs.nixlore.dev>
In-Reply-To: <420300.patch.37ca59e16298@nixpkgs.nixlore.dev>
References: <420300@nixpkgs.nixlore.dev> <420300.patch.37ca59e16298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420300#discussion_r2170779352
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser-quantum.nix b/nixos/modules/services/web-apps/filebrowser-quantum.nix
> @@ -0,0 +1,363 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.services.filebrowser-quantum;
> +  jsonFormat = pkgs.formats.json { };
> +in
> +{
> +  options.services.filebrowser-quantum = with lib; {

```suggestion
  options.services.filebrowser-quantum = {
```
Try not to `with` large namespaces over large code scopes, it might confuse type check and overall readability. Also it's just 3 letters and a dot 😅
