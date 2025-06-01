From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Sun, 01 Jun 2025 04:40:17 +0000
Message-ID: <412777.c2926491368@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-2926491368
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got the magic combination that seems to work:

```
services.resolved.enable = true;
services.resolved.llmnr = "false";
services.avahi.enable = true;
```

My understanding is resolved doesn't conflict with avahi, but the llmnr service which is enabled by default does.
