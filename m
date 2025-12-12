From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cupsd: CUPS cannot resolve mDNS printer addresses via avahi: System error
Date: Fri, 12 Dec 2025 10:06:10 +0000
Message-ID: <395253.c3645800255@nixpkgs.nixlore.dev>
In-Reply-To: <395253@nixpkgs.nixlore.dev>
References: <395253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395253#issuecomment-3645800255
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa, thanks, this does work. Like @linsui said, firewall option is set to true by default.

```nix
{
  services.printing.enable = true;
  services.resolved.enable = true;
  services.avahi.enable = true;
}
```

So the problem was that `avahi` was not enabled (ah, yes...), which indeed adds the missing package...but via the env var rather than `environment.systemPackages`.

I wonder if `resolved` is even needed. Though some other stuff might already enable it anyway, so forcefully disabling it might break something else, I think.

https://github.com/NixOS/nixpkgs/blob/2f9dd3856b3c4eecb9eb4f21dfbdf340c9021169/nixos/modules/services/networking/avahi-daemon.nix?plain=1#L291

https://github.com/NixOS/nixpkgs/blob/2f9dd3856b3c4eecb9eb4f21dfbdf340c9021169/nixos/modules/services/networking/avahi-daemon.nix?plain=1#L346-L348

Looking closer, `nix repl` shows that `nssmdns4`/`nssmdns6` are disabled and this shows up:

```
trace: Obsolete option `services.avahi.interfaces' is used. It was renamed to `services.avahi.allowInterfaces'.
null;
trace: Obsolete option `services.avahi.nssmdns' is used. It was renamed to `services.avahi.nssmdns4'.
false;
```

Yet I didn't find anywhere where `nsmdns` is still used. This means that the `nssmdns` package is not in fact used. And the env var is not even set in shell. So I'm completely clueless as to why now auto discovered printer is printing with no errors (kinda).

Though I had a printed error code on page 3, after which the printing has stopped. And after 10–30 seconds it resumed, starting from page 1 with no issues. So 3 wasted pages. Looking at very few web results, it may be just a fluke. I'll try later again and see if it happens again. I never had this.
