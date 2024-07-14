From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.samsungtv-smart: init at 0.13.5
Date: Sun, 14 Jul 2024 12:06:03 +0000
Message-ID: <326987.rc1677121142@nixpkgs.nixlore.dev>
In-Reply-To: <326987.patch.d6b008f3b052@nixpkgs.nixlore.dev>
References: <326987@nixpkgs.nixlore.dev> <326987.patch.d6b008f3b052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326987#discussion_r1677121142
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/samsungtv-smart/default.nix b/pkgs/servers/home-assistant/custom-components/samsungtv-smart/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ollo69";
> +    repo = "ha-samsungtv-smart";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-12wx8HaTEFQZOnxfcuAKFOXPdDpfAl608N1E6gmWqBI=";
> +  };
> +
> +  propagatedBuildInputs = [ aiofiles casttube websocket-client wakeonlan ];

```suggestion
  dependencies = [ aiofiles casttube websocket-client wakeonlan ];
```

Newer lingo to specify runtime dependencies.
