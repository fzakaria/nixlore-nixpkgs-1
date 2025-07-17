From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: Secret configuration in the immich service
Date: Thu, 17 Jul 2025 05:55:52 +0000
Message-ID: <369379.c3082661498@nixpkgs.nixlore.dev>
In-Reply-To: <369379@nixpkgs.nixlore.dev>
References: <369379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369379#issuecomment-3082661498
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone with something a little more involved myself:

```nix
let
  immich-oidc-secret-template = "#=OIDC_CLIENT_SECRET=#";
  immich-secret-conf-dir = "/run/immich-conf";
in {
  age.secrets.immich-oidc = {
    owner = "immich";
    group = "users";
    file = ../secrets/immich-oidc-secret.age;
  };

  services.immich = {
    enable = true;
    openFirewall = false;
    host = "0.0.0.0";
    port = config.site.apps.immich.port;
    mediaLocation = immich-data;
    settings = {
      oauth = {
        ...
        clientSecret = immich-oidc-secret-template;
      ...
    };
    environment = {
      IMMICH_CONFIG_FILE = lib.mkForce "${immich-secret-conf-dir}/immich.json";
    };
  };

  systemd.services.immich-server = {
    preStart = let
      refConfig = (pkgs.formats.json { }).generate "immich.json" config.services.immich.settings;
      newConfig = "${immich-secret-conf-dir}/immich.json";
      replaceSecretBin = "${pkgs.replace-secret}/bin/replace-secret";
    in ''
    umask 077
    cp -f '${refConfig}' '${newConfig}'
    chmod u+w '${newConfig}'
    ${replaceSecretBin} '${immich-oidc-secret-template}' '${config.age.secrets.immich-oidc.path}' '${newConfig}'
    '';
  };

  systemd.tmpfiles.rules = [
    "d ${immich-secret-conf-dir} 0700 immich immich"
  ];
}
```
