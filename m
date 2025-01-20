From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntfy-sh: Add options for secrets files
Date: Mon, 20 Jan 2025 11:06:39 +0000
Message-ID: <352461.c2602123002@nixpkgs.nixlore.dev>
In-Reply-To: <352461@nixpkgs.nixlore.dev>
References: <352461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352461#issuecomment-2602123002
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I do this is to use environment variables. Read this page for an explanation: https://docs.ntfy.sh/config/.
You can just enter your secrets in an encrypted file and use something like this to feed them to ntfy:
```
systemd.services.ntfy-sh.serviceConfig.EnvironmentFile = config.age.secrets.ntfy_secrets.path;
```
