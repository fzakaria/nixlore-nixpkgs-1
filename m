From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Fri, 20 Jun 2025 08:38:06 +0000
Message-ID: <418299.rc2158364148@nixpkgs.nixlore.dev>
In-Reply-To: <418299.r2945046460@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev> <418299.r2945046460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#discussion_r2158364148
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-usage-monitor/package.nix b/pkgs/by-name/cl/claude-code-usage-monitor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Real-time Claude Code usage monitor with predictions and warnings";
> +    mainProgram = "claude-code-usage-monitor";
> +    homepage = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ eleloi ];
> +  };

```suggestion
  meta = {
    description = "Real-time Claude Code usage monitor with predictions and warnings";
    mainProgram = "claude-code-usage-monitor";
    homepage = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ eleloi ];
  };
```
Avoid `with lib`, it's a large scope and it slows down eval
