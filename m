From: "mrshiposha" <mrshiposha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbird: the final config files are world-readable (not from /nix/store)
Date: Sun, 05 Jan 2025 23:26:12 +0000
Message-ID: <371286.c2571787493@nixpkgs.nixlore.dev>
In-Reply-To: <371286@nixpkgs.nixlore.dev>
References: <371286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371286#issuecomment-2571787493
X-GitHub-Login: mrshiposha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed in the local config like this:

```console
systemd.services.netbird-management = {
  serviceConfig.StateDirectoryMode = 0750;
};
```
