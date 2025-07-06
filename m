From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semaphoreui: init at v2.19.17
Date: Sun, 06 Jul 2025 19:51:40 +0000
Message-ID: <422896.rc2188542853@nixpkgs.nixlore.dev>
In-Reply-To: <422896.patch.5339861e9e89@nixpkgs.nixlore.dev>
References: <422896@nixpkgs.nixlore.dev> <422896.patch.5339861e9e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422896#discussion_r2188542853
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semaphoreui/package.nix b/pkgs/by-name/se/semaphoreui/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ vysakh ];
> +    mainProgram = "semaphore";
> +  };

```suggestion
  meta = {
    description = "Modern UI and powerful API for Ansible, Terraform, OpenTofu, PowerShell and other DevOps tools";
    homepage = "https://semaphoreui.com/";
    changelog = "https://github.com/semaphoreui/semaphore/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ vysakh ];
    mainProgram = "semaphore";
  };
```
