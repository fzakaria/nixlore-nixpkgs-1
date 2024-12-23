From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow in logind to specify a delay for hibernating when using "sleep-then-hibernating"
Date: Mon, 23 Dec 2024 23:18:42 +0000
Message-ID: <281081.c2560420257@nixpkgs.nixlore.dev>
In-Reply-To: <281081@nixpkgs.nixlore.dev>
References: <281081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281081#issuecomment-2560420257
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could just use the `systemd.sleep.extraConfig` to append your `HibernateDelaySec` line to `sleep.conf`.

```nix
{
  systemd.sleep.extraConfig = "HibernateDelaySec=1h";
}
```
