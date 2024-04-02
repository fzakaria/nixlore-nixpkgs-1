From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: web-eid-app: can not sign with Estonian ID card
Date: Tue, 02 Apr 2024 08:09:12 +0000
Message-ID: <300435.c2031347771@nixpkgs.nixlore.dev>
In-Reply-To: <300435@nixpkgs.nixlore.dev>
References: <300435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300435#issuecomment-2031347771
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: modified according to <https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-2031506760>

# Tested working procedure:

## Installation

1. Install the `web-eid-app` package in NixOS

   Insert in `configuration.nix`:

   important: do **not** add `firefox-esr` in packages!

   ```nix
    packages = with pkgs; [
      web-eid-app
      p11-kit
      opensc
      
    ];
   ```
   and below:

   ```nix
   services.pcscd.enable = true;
   programs.firefox.enable = true;
   programs.firefox.package = pkgs.firefox-esr;
   programs.firefox.nativeMessagingHosts.packages = [ pkgs.web-eid-app ];
   programs.firefox.policies.SecurityDevices.p11-kit-proxy = "${pkgs.p11-kit}/lib/p11-kit-proxy.so";
   # Authentification
   environment.etc."pkcs11/modules/opensc-pkcs11".text = ''
     module: ${pkgs.opensc}/lib/opensc-pkcs11.so
   '';
   ```
2. Enable logging (for testing only)

   1. Enable logging:

      ```sh
      echo 'logging=true' > ~/.config/RIA/web-eid.conf
      ```
   2. Check success:

      ```sh
      web-eid
      ```
      A dialogue _About Web eID_ window appears. Click on `[Cancel]`.

      ```sh
      cat /.local/share/RIA/web-eid/web-eid.log
      ```
      You should see something like:

      ```
      2024-03-31T06:56:42.804Z INFO src/controller/controller.cpp:72:void Controller::run() - "web-eid" app "2.4.0+0" running in command-line mode
      ```
3. Install the browser extension within Firefox from
   [Web eID – Get this Extension for Firefox (en-US)](https://addons.mozilla.org/en-US/firefox/addon/web-eid-webextension/)

4. Check success

   1. Enable logging:
   1. Insert Estionan ID card.
   2. Check with DigiDoc that the card reader works and the ID card reader and
      driver works. (Ok)
   3. Goto <https://web-eid.eu/> and click on `[Authenticate]`.

      Type pin1, you should see:

          Digital signing
          Welcome, XXX XXX!

       Press the button `[Sign document]`, then type pin2, you should see:

            Digital signing
            Welcome, XXX XXX!
            Signature added: example-for-signing.asice
