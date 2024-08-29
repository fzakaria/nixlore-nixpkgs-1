From: "hyperparabolic" <hyperparabolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet - use lib.mkDefault for GTK theme options
Date: Thu, 29 Aug 2024 02:18:49 +0000
Message-ID: <335889.c2316586156@nixpkgs.nixlore.dev>
In-Reply-To: <335889@nixpkgs.nixlore.dev>
References: <335889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335889#issuecomment-2316586156
X-GitHub-Login: hyperparabolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The options are still documented when inside the freeform setting and then rendered into the doc. That's the correct approach here and what should be done.

I looked at this again for a second with intent to document `programs.regreet.GTK` and this is in an awkward spot now. The `(pkgs.formats.toml {}).type` doesn't seem to offer any built in way to document its args. I think it might still be possible with something like:
```
settings = lib.mkOption {
  type = types.submodule {
    freeformType = settingsFormat.type;
    options = {
      // document GTK.* here
    };
  };
  description = ''
    ReGreet·configuration·file.·Refer⤶                                                                                                                                         
    <https://github.com/rharish101/ReGreet/blob/main/regreet.sample.toml>⤶                                                                                                     
    for·options
  '';
};
```
but I'm not sure how to handle defaults. Ideally I'd set `programs.regreet.settings.GTK.*` properties only if they have non-default values, but I'm not sure how to do that. Any hard coded defaults here would override changes to regreet package defaults, or make it so they couldn't implement theme discovery or similar in the future.

Thoughts? Is there something I'm missing here?
