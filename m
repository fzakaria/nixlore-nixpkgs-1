From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: web-eid-app: can not sign with Estonian ID card
Date: Sun, 31 Mar 2024 07:37:00 +0000
Message-ID: <300435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300435
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reproduce

## Install

1. Install the `web-eid-app` package in NixOS

   Insert in `configuration.nix`:

   ```nix
    packages = with pkgs; [
      firefox-esr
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

4. Link the `web-eid` manifest into the browser configuration

   ```sh
   mkdir -p ~/.mozilla/native-messaging-hosts/
   cd ~/.mozilla/native-messaging-hosts/
   ln -s "$(dirname $(dirname $(realpath $(which web-eid))))/share/web-eid/eu.webeid.json" .

5. Check success

   1. Enable logging: 
   1. Insert Estionan ID card.
   2. Check with DigiDoc that the card reader works and the ID card reader and
      driver works. (Ok)
   3. Goto <https://web-eid.eu/> and click on `[Authenticate]`.



## Incorrect result


Unfortunately, I get the following error page in the browser:

```Authentication failed
[Code]
ERR_WEBEID_NATIVE_UNAVAILABLE
[Message]
a message from native application was expected, but native application closed connection
```

Furthermore, no log message in `/.local/share/RIA/web-eid/web-eid.log`.

Help is welcome.

I also filed a bug report upstream: https://github.com/web-eid/web-eid-app/issues/317

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300435
