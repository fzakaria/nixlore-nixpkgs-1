From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/printers: fix `ppdOptions` of ensured printers
Date: Thu, 16 May 2024 18:48:39 +0000
Message-ID: <312261.c2115965760@nixpkgs.nixlore.dev>
In-Reply-To: <312261@nixpkgs.nixlore.dev>
References: <312261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312261#issuecomment-2115965760
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code

```nix
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.foomatic-db-ppds ];
  hardware.printers.ensurePrinters = [{
    name = "myprinter";
    model = "foomatic-db-ppds/Samsung-ML-371x-Postscript-Samsung.ppd.gz";
    deviceUri = "socket://123.123.123.123:9100";
    ppdOptions.Duplex = "DuplexNoTumble";
  }];
```

should add a printer `myprinter` to your system.  With current `nixos-unstable` branch, `lpoptions -p myprinter -l` will output

```
Duplex/Double-sided Printing: *None DuplexNoTumble DuplexTumble
```

i.e., the option was *not* used.  With the pull request at hand applied, `lpoptions -p myprinter -l` will instead output

```
Duplex/Double-sided Printing: None *DuplexNoTumble DuplexTumble
```

showing that the option got applied properly.
