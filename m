From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonMail Bridge 3.14 fails to start on Nixos unstable with Qt 6.8
Date: Mon, 21 Oct 2024 17:41:44 +0000
Message-ID: <350165.c2427341365@nixpkgs.nixlore.dev>
In-Reply-To: <350165@nixpkgs.nixlore.dev>
References: <350165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350165#issuecomment-2427341365
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI-based workaround completed while https://github.com/NixOS/nixpkgs/pull/350283 gets merged:

1. Ensure you have gnome-keyring working, and install the CLI tools to access it, along with the CLI version of bridge:
```
home-manager.users.youruser = { lib, ... }: {
  services.gnome-keyring.enable = true;
};
services.gnome.gnome-keyring.enable = true;
environment.system-packages = with pkgs; {
  libsecret
  protonmail-bridge
};
```
2. Start the interactive session with `protonmail-bridge --cli`, login and let it sync. Grab the mail client passwords (IMAP/SMTP) for your account, then exit the interactive session.
Before starting the non-interactive session, use this command:

`secret-tool store --label='protonmail/bridge-v3/users/bridge-vault-key' label 'Proton Mail Bridge Credentials' server 'protonmail/bridge-v3/users/bridge-vault-key' username 'bridge-vault-key'`

...and provide as password the same value you get in the entry you can already find in Seahorse (Gnome Keyring tool). You'll end up with two different entries with the same vault key.

Now you can run the non-interactive session without having your account wiped because it can't find a vault key.

3. In case you want to run it as a service, on user login:
```
systemd.user.services = {
  protonmail-bridge = {
    after = [ "network.target" ];
    description = "ProtonMail Bridge";
    enable = true;
    serviceConfig = {
      Type = "simple";
      ExecStart = ''${pkgs.protonmail-bridge}/bin/protonmail-bridge --noninteractive'';
    };
    unitConfig.ConditionUser = "youruser";
      wantedBy = [ "default.target" ];
    };
};
```
