From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules: add nominatim module and test
Date: Fri, 27 Jun 2025 22:01:56 +0000
Message-ID: <420050.c3014438248@nixpkgs.nixlore.dev>
In-Reply-To: <420050@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050#issuecomment-3014438248
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is fantastic stuff, great work! :+1:

I wanted to test it locally, so I added:
```
    services.nominatim = {
      enable = true;
      ui = {
        enable = true;
        package = (systemPkgsNominatim "x86_64-linux").nominatim-ui;
      };
    };
```
(never mind `systemPkgsNominatim` it's just how I wired up the flake for this PR)

but I got `error: The option 'services.nominatim.hostName' was accessed but has no value defined. Try setting the option.`

so I set it to "localhost" but then I got:
```
error:
       Failed assertions:
       - You must define `security.acme.certs.<name>.email` or
       `security.acme.defaults.email` to register with the CA. Note that using
       many different addresses for certs may trigger account rate limits.

       - You must accept the CA's terms of service before using
       the ACME module by setting `security.acme.acceptTerms`
       to `true`. For Let's Encrypt's ToS see https://letsencrypt.org/repository/
```
so it seems I can't serve this without SSL + an actual cert? i.e. if I want to just test it, or terminate SSL elsewhere?
Maybe I'm missing something?
