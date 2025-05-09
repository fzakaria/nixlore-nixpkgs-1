From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add home-assistant custom component rct-power
Date: Fri, 09 May 2025 22:26:54 +0000
Message-ID: <405715.rc2082572677@nixpkgs.nixlore.dev>
In-Reply-To: <405715.patch.98e026135c22@nixpkgs.nixlore.dev>
References: <405715@nixpkgs.nixlore.dev> <405715.patch.98e026135c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405715#discussion_r2082572677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/rct_power/package.nix b/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [
> +    rctclient
> +  ];
> +
> +  #skip phases with nothing to do
> +  dontConfigure = true;
> +  dontBuild = true;
> +  doCheck = false;

```suggestion
  doCheck = false; # no tests
```

The other phases are meaningless in `buildHomeAssistantComponent`. Check the code here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/build-custom-component/default.nix
