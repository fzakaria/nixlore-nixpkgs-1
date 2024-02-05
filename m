From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.emporia_vue: init at 0.8.3
Date: Mon, 05 Feb 2024 18:15:32 +0000
Message-ID: <285927.rc1478688610@nixpkgs.nixlore.dev>
In-Reply-To: <285927.patch.57b638490339@nixpkgs.nixlore.dev>
References: <285927@nixpkgs.nixlore.dev> <285927.patch.57b638490339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285927#discussion_r1478688610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix b/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  owner = "presto8";
> +  domain = "emporia_vue";
> +  version = "0.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "magico13";
> +    repo = "ha-emporia-vue";
> +    rev = "master";

We cannot use either branch directly since then the hash would change as soon as a new commit would be done.

```suggestion
    rev = "v${version}";
```
