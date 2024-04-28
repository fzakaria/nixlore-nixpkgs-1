From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.debugpy: init at 2023.3.13121011
Date: Sun, 28 Apr 2024 13:31:09 +0000
Message-ID: <307453.rc1582159518@nixpkgs.nixlore.dev>
In-Reply-To: <307453.patch.d78c626d9b72@nixpkgs.nixlore.dev>
References: <307453@nixpkgs.nixlore.dev> <307453.patch.d78c626d9b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307453#discussion_r1582159518
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2853,6 +2853,22 @@ let
> [...]
> +          hash = "sha256-owYUEyQl2FQytApfuI97N4y9p7/dL0lu6EBk/AzSMjw=";
> +        };
> +        meta = with lib; {
> +          description = " Python debugger (debugpy) extension for VS Code";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.debugpy";
> +          homepage = "https://github.com/Microsoft/vscode-python-debugger";
> +          license = licenses.mit;
> +          maintainers = with maintainers; [ carlthome ];

```suggestion
        meta = {
          description = "Python debugger (debugpy) extension for VS Code";
          downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.debugpy";
          homepage = "https://github.com/Microsoft/vscode-python-debugger";
          license = lib.licenses.mit;
          maintainers = [ lib.maintainers.carlthome ];
```
Without an extra space at the beginning of the description and `with` statement
