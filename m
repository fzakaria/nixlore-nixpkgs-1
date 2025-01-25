From: "mihakrumpestar" <mihakrumpestar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cups / cups-browsed is not working with Brother printers
Date: Sat, 25 Jan 2025 09:06:30 +0000
Message-ID: <292819.c2613854607@nixpkgs.nixlore.dev>
In-Reply-To: <292819@nixpkgs.nixlore.dev>
References: <292819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292819#issuecomment-2613854607
X-GitHub-Login: mihakrumpestar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbaechler I am trying to set up Brother_HL_L3270CDW, and it seems fine (toner level, drum unit health are all showing fine) until I try to print something on it. The problem is that the printer returns OK (as printed) immediately after sending the print job, without actually printing anything. The printer works fine on Windows machines, so he is not at fault here.

Here is a part of CUPS log:

```log
5 09:37:00 krumpy-miha-workstation cupsd[1674]: REQUEST localhost - - "POST / HTTP/1.1" 200 18146 CUPS-Get-PPDs -
jan 25 09:37:19 krumpy-miha-workstation cupsd[1674]: Saving printers.conf...
jan 25 09:37:19 krumpy-miha-workstation cupsd[1674]: Generating printcap /etc/printcap...
jan 25 09:37:19 krumpy-miha-workstation cupsd[1674]: Saving subscriptions.conf...
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: [Job ???] Request file type is application/vnd.cups-pdf-banner.
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: [Job 51] Adding start banner page "none".
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: [Job 51] Adding end banner page "none".
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: [Job 51] File of type application/vnd.cups-pdf-banner queued by "krumpy-miha".
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: [Job 51] Queued on "Brother_HL_L3270CDW_series" by "krumpy-miha".
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: [Job 51] Started filter /nix/store/gxgv9zmagqygbxz309riv02vpf2i6cjz-cups-progs/lib/cups/filter/universal (PID 8376)
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: [Job 51] Started filter /nix/store/gxgv9zmagqygbxz309riv02vpf2i6cjz-cups-progs/lib/cups/filter/brother_lpdwrapper_hll3270cdw (PID 8377)
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: [Job 51] Started backend /nix/store/gxgv9zmagqygbxz309riv02vpf2i6cjz-cups-progs/lib/cups/backend/lpd (PID 8378)
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: REQUEST localhost - krumpy-miha "POST /printers/Brother_HL_L3270CDW_series HTTP/1.1" 200 450 Print-Job successful-ok
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: REQUEST localhost - - "POST /admin/ HTTP/1.1" 401 228 CUPS-Add-Modify-Printer successful-ok
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: Printer "Brother_HL_L3270CDW_series" modified by "root".
jan 25 09:37:34 krumpy-miha-workstation cupsd[1674]: REQUEST localhost - root "POST /admin/ HTTP/1.1" 200 228 CUPS-Add-Modify-Printer successful-ok
jan 25 09:37:35 krumpy-miha-workstation cupsd[1674]: Brother_HL_L3270CDW_series krumpy-miha 51 [25/Jan/2025:09:37:35 +0100] total 0 - localhost Test Page - -
jan 25 09:37:35 krumpy-miha-workstation cupsd[1674]: [Job 51] Job completed.
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: [Job 52] Adding start banner page "none".
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: [Job 52] Queued on "Brother_HL_L3270CDW_series" by "krumpy-miha".
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: REQUEST localhost - - "POST /printers/Brother_HL_L3270CDW_series HTTP/1.1" 200 689 Create-Job successful-ok
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: [Job 52] File of type application/postscript queued by "krumpy-miha".
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: [Job 52] Adding end banner page "none".
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: [Job 52] Started filter /nix/store/gxgv9zmagqygbxz309riv02vpf2i6cjz-cups-progs/lib/cups/filter/universal (PID 8770)
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: [Job 52] Started filter /nix/store/gxgv9zmagqygbxz309riv02vpf2i6cjz-cups-progs/lib/cups/filter/brother_lpdwrapper_hll3270cdw (PID 8771)
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: [Job 52] Started backend /nix/store/gxgv9zmagqygbxz309riv02vpf2i6cjz-cups-progs/lib/cups/backend/lpd (PID 8772)
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: REQUEST localhost - - "POST /printers/Brother_HL_L3270CDW_series HTTP/1.1" 200 145227 Send-Document successful-ok
jan 25 09:37:58 krumpy-miha-workstation cupsd[1674]: REQUEST localhost - - "POST /admin/ HTTP/1.1" 401 228 CUPS-Add-Modify-Printer successful-ok
```

Nothing seems wrong.

I suspect I am doing something wrong with the driver installation, so I would be grateful if you could provide me with yours if it is different from mine:

```nix
{
  stdenv,
  lib,
  fetchurl,
  perl,
  gnused,
  dpkg,
  makeWrapper,
  autoPatchelfHook,
  libredirect,
}:

stdenv.mkDerivation rec {
  pname = "cups-brother-hll3270cdw";
  version = "1.0.2";
  src = fetchurl {
    url = "https://download.brother.com/welcome/dlf103926/hll3270cdwpdrv-${version}-0.i386.deb";
    sha256 = "1ss0gg51psg798zcj06brswingjgif1kzz15wxzp38vmwzzaa4gq";
  };

  nativeBuildInputs = [
    dpkg
    makeWrapper
    autoPatchelfHook
  ];

  buildInputs = [
    perl
    gnused
    libredirect
  ];

  unpackPhase = "dpkg-deb -x $src .";

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"
    cp -pr opt "$out"
    cp -pr usr/bin "$out/bin"
    rm "$out/opt/brother/Printers/hll3270cdw/cupswrapper/cupswrapperhll3270cdw"

    mkdir -p "$out/lib/cups/filter" "$out/share/cups/model"

    ln -s "$out/opt/brother/Printers/hll3270cdw/cupswrapper/brother_lpdwrapper_hll3270cdw" \
      "$out/lib/cups/filter/brother_lpdwrapper_hll3270cdw"
    ln -s "$out/opt/brother/Printers/hll3270cdw/cupswrapper/brother_hll3270cdw_printer_en.ppd" \
      "$out/share/cups/model/brother_hll3270cdw_printer_en.ppd"

    runHook postInstall
  '';

  # Fix global references and replace auto discovery mechanism
  # with hardcoded values.
  #
  # The configuration binary 'brprintconf_hll3270cdw' and lpd filter
  # 'brhll3270cdwfilter' has hardcoded /opt format strings.  There isn't
  # sufficient space in the binaries to substitute a path in the store, so use
  # libredirect to get it to see the correct path.  The configuration binary
  # also uses this format string to print configuration locations.  Here the
  # wrapper output is processed to point into the correct location in the
  # store.

  postFixup = ''
    substituteInPlace $out/opt/brother/Printers/hll3270cdw/lpd/filter_hll3270cdw \
      --replace "my \$BR_PRT_PATH =" "my \$BR_PRT_PATH = \"$out/opt/brother/Printers/hll3270cdw/\"; #" \
      --replace "PRINTER =~" "PRINTER = \"hll3270cdw\"; #"

    substituteInPlace $out/opt/brother/Printers/hll3270cdw/cupswrapper/brother_lpdwrapper_hll3270cdw \
      --replace "PRINTER =~" "PRINTER = \"hll3270cdw\"; #" \
      --replace "my \$basedir = \`readlink \$0\`" "my \$basedir = \"$out/opt/brother/Printers/hll3270cdw/\""

    wrapProgram $out/bin/brprintconf_hll3270cdw \
      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
      --set NIX_REDIRECTS /opt=$out/opt

    wrapProgram $out/opt/brother/Printers/hll3270cdw/lpd/brhll3270cdwfilter \
      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
      --set NIX_REDIRECTS /opt=$out/opt

    substituteInPlace $out/bin/brprintconf_hll3270cdw \
      --replace \"\$"@"\" \"\$"@\" | LD_PRELOAD= ${gnused}/bin/sed -E '/^(function list :|resource file :).*/{s#/opt#$out/opt#}'"
  '';

  meta = with lib; {
    description = "Brother HL-L3270CDW printer driver";
    license = licenses.unfree;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    maintainers = with maintainers; [ ];
    platforms = [
      "x86_64-linux"
      "i686-linux"
    ];
    homepage = "http://www.brother.com/";
    downloadPage = "https://support.brother.com/g/b/downloadend.aspx?c=us&lang=en&prod=hll3270cdw_us_eu_as&os=128&dlid=dlf103926_000&flang=4&type3=10283";
  };
}
```

System:

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`
```
