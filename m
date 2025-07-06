From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Sun, 06 Jul 2025 05:57:47 +0000
Message-ID: <418452.c3040974816@nixpkgs.nixlore.dev>
In-Reply-To: <418452@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#issuecomment-3040974816
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for third-party extensions and extension manager:

in serviceConfig
```
BindPaths = [
    "${extensionDir}:${pkgs.sillytavern}/opt/sillytavern/public/scripts/extensions/third-party"
];
```

```
systemd.tmpfiles.rules = [ d '${extensionDir}' 0700 ${user} ${group} - -" ];
```
