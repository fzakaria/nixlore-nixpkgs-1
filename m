From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.dreame-vacuum: init at 1.0.4, python312Packages.py-mini-racer: init at 0.6.0
Date: Mon, 13 Jan 2025 12:41:34 +0000
Message-ID: <356473.rc1913133255@nixpkgs.nixlore.dev>
In-Reply-To: <356473.patch.e251436f3637@nixpkgs.nixlore.dev>
References: <356473@nixpkgs.nixlore.dev> <356473.patch.e251436f3637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356473#discussion_r1913133255
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/dreame-vacuum/package.nix b/pkgs/servers/home-assistant/custom-components/dreame-vacuum/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  buildHomeAssistantComponent,
> +  fetchFromGitHub,
> +  python312Packages,

Never consume `python312Packages` in `home-assistant-custom-components`. You must consume the same package set that home-assistant provides. To that end you can just consume the dependencies up here.

```suggestion
  numpy,
  pillow,
  ...,
```

And please sort this list.
