From: "half-duplex" <half-duplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: Secret configuration in the immich service
Date: Thu, 17 Jul 2025 02:40:44 +0000
Message-ID: <369379.c3082247079@nixpkgs.nixlore.dev>
In-Reply-To: <369379@nixpkgs.nixlore.dev>
References: <369379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369379#issuecomment-3082247079
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround with sops ([full](https://github.com/half-duplex/nixos-config/blob/2f5496ab35cabbea3caf9579a44290130e31a66e/modules/nixos/immich/default.nix)):
```nix
services.immich = {
  enable = true;
  environment.IMMICH_CONFIG_FILE = config.sops.templates."immich.json".path;
  settings = null; # let sops write it
};
sops = {
  secrets = lib.genAttrs
      ["oauth_client_id" "oauth_client_secret"]
      (_: {sopsFile = secrets/${config.networking.hostName}.yaml;});
  templates."immich.json" = {
    mode = "0440";
    owner = "${config.services.immich.user}";
    group = "${config.services.immich.group}";
    content = lib.strings.toJSON {
      newVersionCheck.enabled = false;
      oauth = {
        clientId = "${config.sops.placeholder.oauth_client_id}";
        clientSecret = "${config.sops.placeholder.oauth_client_secret}";
      };
      restartUnits = ["immich-server.service" "immich-machine-learning.service"];
      # etc
    };
  };
};
```
