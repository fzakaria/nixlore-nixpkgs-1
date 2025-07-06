From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Sun, 06 Jul 2025 20:05:11 +0000
Message-ID: <422796.rc2188554082@nixpkgs.nixlore.dev>
In-Reply-To: <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2188554082
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  doCheck = false;
> +  pythonImportsCheck = [ "agents" ];
> +
> +  meta = with lib; {
> +    description = "OpenAI Agents SDK - A lightweight, powerful framework for multi-agent workflows";
> +    homepage = "https://github.com/openai/openai-agents-python";
> +    license = licenses.mit;
> +    maintainers = [ wvhulle ];

> @acid-bong I don't understand why CI is failing on my maintainer entry. It is visible in maintainer-list.nix. (Although I added it recently in a git ammend)

It's because of this:
```suggestion
    maintainers = with maintainers; [ wvhulle ];
```
