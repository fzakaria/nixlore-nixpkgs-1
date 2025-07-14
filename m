From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vector: serviceConfig.LoadCredential support
Date: Mon, 14 Jul 2025 16:34:33 +0000
Message-ID: <377889.c3070225896@nixpkgs.nixlore.dev>
In-Reply-To: <377889@nixpkgs.nixlore.dev>
References: <377889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377889#issuecomment-3070225896
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I had the same issue and want to share my results.

I had to file a PR #425119 in order to make this work. By default, the module validates the configuration via `vector validate ...` and since we interpolate Environment variables this check would fail. Therefore, note the `services.vector.validateConfig = false;` Otherwise you can now use it with sops-nix without a problem. If you have any questions feel free to ask :).

```nix
    # load the credentials into '/run/credentials/vector.service'
    systemd.services.vector.serviceConfig.LoadCredential = "test:/tmp/test.txt"

    services.vector = {
      enable = true;
      validateConfig = false;

      settings = {
        # load credentials
        secret.directory_backend = {
          type = "directory";
          path = "\${CREDENTIALS_DIRECTORY}";
          remove_trailing_whitespace = true;
        };

        # there are some fields missing for this to work
        sources.test_metrics = {
          type = "prometheus_scrape";
          auth = {
            strategy = "basic";
            user = "prometheus";
            password = "SECRET[directory_backend.test]";
          };
        };
      };
    };
```
