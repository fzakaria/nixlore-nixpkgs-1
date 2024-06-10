From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] streamdeck-ui: 3.1.0 -> 4.1.2
Date: Mon, 10 Jun 2024 20:07:48 +0000
Message-ID: <318899.rc1633770113@nixpkgs.nixlore.dev>
In-Reply-To: <318899.patch.5881753f6213@nixpkgs.nixlore.dev>
References: <318899@nixpkgs.nixlore.dev> <318899.patch.5881753f6213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318899#discussion_r1633770113
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -74,25 +94,32 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      pytest
> +      pytest-qt
> +      pytest-mock
> +    ]);
>  
>    checkPhase = ''
> +    # The tests needs to find the log file
> +    export STREAMDECK_UI_LOG_FILE=$(pwd)/.streamdeck_ui.log

Is there a better way of doing this?
