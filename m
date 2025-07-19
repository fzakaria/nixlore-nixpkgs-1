From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: error loading secret permission denied
Date: Sat, 19 Jul 2025 12:09:23 +0000
Message-ID: <325374.c3092317491@nixpkgs.nixlore.dev>
In-Reply-To: <325374@nixpkgs.nixlore.dev>
References: <325374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325374#issuecomment-3092317491
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These days the systemd credentials machinery could make this much nicer,

```
    systemd."authelia-${instance}".serviceConfig = {
      LoadCredential = [
        "storageEncryptionKeyFile:${config.age.secrets."authelia.storageEncryptionKeyFile".path}"
        "ldapPasswordFile:${config.age.secrets."authelia.ldapPasswordFile".path}"
        "jwtSecretFile:${config.age.secrets."authelia.jwtSecretFile".path}"
      ];
    };
```

Coupled with eg.

```
    environmentVariables = {
      AUTHELIA_AUTHENTICATION_BACKEND_LDAP_PASSWORD_FILE = "%d/ldapPasswordFile";
      AUTHELIA_IDENTITY_VALIDATION_RESET_PASSWORD_JWT_SECRET_FILE = "%d/jwtSecretFile";
      AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE = "%d/storageEncryptionKeyFile";
    };
```

Might even bring us close to not needing the user/group anymore
