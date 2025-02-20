From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ufbt: init at 0.2.5, flipperzero-toolchain: init at 39
Date: Thu, 20 Feb 2025 09:41:55 +0000
Message-ID: <381255.c2670963039@nixpkgs.nixlore.dev>
In-Reply-To: <381255@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255#issuecomment-2670963039
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CodeRadu, thank you for this package! I tested it with `nix-shell -I nixpkgs=https://github.com/CodeRadu/nixpkgs/archive/ufbt.tar.gz -p ufbt` and it builds and runs! 👍️

Then I wanted to test building something:

```bash
# Clone the Flipper Zero firmware repository
git clone https://github.com/flipperdevices/flipperzero-firmware.git --recursive --depth 1
cd flipperzero-firmware

# Clone the Flipper Zero application repository
cd applications_user
git clone https://github.com/pbek/usb_hid_autofire.git

cd ..

# Build the application
ufbt fap_usb_hid_autofire
```

But I got the warning and error message:

```
scons: Entering directory `/home/omega/.ufbt/current/scripts/ufbt'

fbt: warning: App folder '/home/omega/Code/flipperzero-firmware': missing manifest (application.fam)
LoadAppManifest, line 130, in file "/home/omega/.ufbt/current/scripts/fbt_tools/fbt_apps.py"
scons: *** No targets specified and no Default() targets found.  Stop.
Found nothing to build
```

Did you see that somewhere yourself?
