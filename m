From: "Sntx626" <Sntx626@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Thu, 20 Jun 2024 00:05:10 +0000
Message-ID: <264454.c2179593080@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-2179593080
X-GitHub-Login: Sntx626
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few things I want to say about this PR.

*First of all: It's working.*

- This PR provides the binaries `portmaster-core` and `portmaster-start`, as well as a nixos-module to run `portmaster-core` as a system service.
- If `services.portmaster.devmode.enable = true;`, then you can use portmaster "mostly normally" when you open up your webbrowser at `127.0.0.1:817`.

However to make it a more complete package we still need to do a few things.

- **CURRENT BLOCKER:** Ensure that the service properly starts on every device, when using the module with my desktop, it always worked. However on my laptop I occasionally needed to run `sudo systemctl restart portmaster` to have internet after a reboot
- Update portmaster 1.6.5 -> 1.6.10, however this needs go >= 1.22 from the current nixpkgs
- Streamline the nixos-module for portmaster
  - We might want to wrap `portmaster-start` with `pkgs.writeShellScriptBin` and provide the following additional programs `portmaster-app` and `portmaster-notifier` (possibly even move `portmaster-core` -> `portmaster-core-unwrapped` and provide a new `portmaster-core`).
  - This would allow us to pass extra flags, like safing does in their [portmaster.desktop](https://github.com/safing/portmaster/blob/fe7bc629c65df758b03b9041f2030885adb9aa33/packaging/linux/portmaster.desktop#L4)
  - We could also pass the defined `dataDir` as a default flag
  - Add `.desktop` entries
  - Align the systemd service more closely with the recommended [portmaster.service](https://github.com/safing/portmaster/blob/fe7bc629c65df758b03b9041f2030885adb9aa33/packaging/linux/portmaster.service)

**I think we should aim to get this merged first. For that we need more than two of my computers to run/test the nixos module startup behavior. This is needed for it to be merged.**

---

If you want to play around with it manually, I recommend doing the following:

```bash
# Open a shell with portmaster-core available
nix shell "github:nyabinary/nixpkgs/portmaster#portmaster"

# Create a temp dir
PORTMASTER_TEST_DATA=$(mktemp -d)

# Run portmaster core
sudo portmaster-core --data=$PORTMASTER_TEST_DATA -devmode
```

Open up your webbrowser at [127.0.0.1:817](http://127.0.0.1:817)
