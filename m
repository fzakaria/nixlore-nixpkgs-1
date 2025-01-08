From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki-init.service from mediawiki module always fails
Date: Wed, 08 Jan 2025 15:19:19 +0000
Message-ID: <371631.c2577935482@nixpkgs.nixlore.dev>
In-Reply-To: <371631@nixpkgs.nixlore.dev>
References: <371631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371631#issuecomment-2577935482
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes,
```nix
  services.mediawiki = {
    enable = true;
    webserver = "none";
    #...
    database = {
      type = "postgres";
      socket = "/run/postgresql";
      passwordFile = null;
    };
    url = "http://localhost:7220";
    passwordFile = "${config.sops.secrets.mediawiki_password.path}";
    extraConfig = ''
      $wgDBmwschema = 'mediawiki';
      $wgPingback = false;
      $wgUseInstantCommons = true;
      $wgArticlePath = "/$1";
      $wgEnableEmail = false;
      $wgEnableUserEmail = false;
      $wgEmailAuthentication = false;
      $wgUseDynamicDates = true;
      $wgCapitalLinks = false;
      $wgEnableUploads = true;
      wfLoadExtension( 'VisualEditor' );
      wfLoadExtension( 'Cite' );
    '';
  };
```
i guess i'll try toggling some of these…
