From: "glwbr" <glwbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Thu, 10 Oct 2024 17:17:37 +0000
Message-ID: <342140.c2405655316@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2405655316
X-GitHub-Login: glwbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm still experiencing issues, my password also had special characters but even after applying the patch and updating my system, the `wpa_supplicant` is unable to connect using the generated `psk` stored in my secret file. I tested by manually adding the network and using the `psk` directly in `wpa_cli`, and it connects successfully. However, it doesn't work when I try to use the secret file. I'm utilizing `sops-nix`. 

Here’s a snippet from my `secrets.yaml`:

```yaml
example_entry: example_secret
wireless: |
    name_sufix=psk
```

```shell
$ ls -l
-r-------- 1 root root 230 out 10 14:02 wireless
```

Then in my config:

```nix
# wireless.nix 
{config, ...}: {
  sops.secrets.wireless = {
    sopsFile = ../secrets.yaml;
    neededForUsers = true;
  };

  networking.wireless = {
    enable = true;
    fallbackToWPA2 = false;

    secretsFile = config.sops.secrets.wireless.path;

    networks = {
      # ....other networks

      "A_SSID" = {
        psk = "AnExamplePasswordThatMakesItConnect";
        # pskRaw = "ext:name_sufix";
      };
    };

    # Imperative
    allowAuxiliaryImperativeNetworks = true;
    userControlled = {
      enable = true;
      group = "network";
    };

    extraConfig = ''
      update_config=1
    '';
  };

  # Ensure group exists
  users.groups.network = {};
  systemd.services.wpa_supplicant.preStart = "touch /etc/wpa_supplicant.conf";
}
```

This worked with the old syntax `@name_sufix@` maybe I'm messing up with the new syntax? Can you guide me on this?
