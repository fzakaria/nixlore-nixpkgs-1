From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 01 Apr 2024 12:18:41 +0000
Message-ID: <296679.c2029671932@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2029671932
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be rather prudent if we scrap envvars entirely, and instead use the `settings` option to generate YAML instead.

So.. initially I thought this was a good idea. But by the time I finished writing the reply, and in particularly, working out some examples...I think it results in insanely verbose configs that are a pain to work with.


(here starts the initial reply) Yes, I think this is a good idea. Importantly though since the `ocis.yaml` config file contains secrets it cannot be a file that is stored in the nix store. But nixos already has a couple ways to manage this. Here's some ideas for how to handle it:

1. User supplies entire config yaml using something like `services.ocis.configFile`
    * This bypasses all settings we would set in the module. The admin is 100% responsible for ensuring it has the correct values.
    * The file can by a sops/agenix file that is symlinked into place, or if the admin wants, just a plain text file they plop somewhere.
2. We expose `services.ocis.config` which takes a nixlang datastructure that is serialized to yaml using `lib.generators.toYAML`
    * We do not try to enumerate every possible valid option in this datastructure, rather we just serialize it as is.
    * We can use the [`_secret` convention](https://search.nixos.org/options?query=settings+_secret) combined with `replace-secret` to allow embedding of secrets 

One problem with eschewing env vars is that there are 15 separate secrets that are required to bootstrap an ocis instance, but these secrets need to be placed in the config.yaml file multiple times: https://gist.github.com/Ramblurr/9698ae25913a2370c2188cc1d70d8529

I think this problem is well illustrated with the following examples.

Here are three example usages of the nixos module as we're talking about it now:

### Basic, getting started

```nix
services.ocis = {
  enable = true;
  generateInitialSecrets = true;
  insecure = true;
  config = {
    idm = {
      service_user_passwords = {
        admin_password._secret = "/run/secrets/ocis-admin-pass";
      };          
    };
  };
};
```

### Advanced, admin supplies all config

```nix
services.ocis = {
  enable = true;
  configFile = "/run/secrets/ocis.yaml";
};
```

### Intermediate, supplying config in yaml


```nix
  services.ocis = {
    enable = true;
    config = {
      log = { # putting this here just to show what non-secrets look like
        pretty = true;
        color = true;
        level = "info";
      };

      token_manager = {
        jwt_secret._secret._secret = config.sops.secrets.ocis.jwt_secret.path;
      };
      machine_auth_api_key._secret._secret = config.sops.secrets.ocis.machine_auth_api_key.path;
      system_user_api_key._secret._secret = config.sops.secrets.ocis.system_user_api_key.path;
      transfer_secret._secret._secret = config.sops.secrets.ocis.transfer_secret.path;
      system_user_id._secret._secret = config.sops.secrets.ocis.system_user_id.path;
      admin_user_id._secret._secret = config.sops.secrets.ocis.admin_user_id.path;
      graph = {
        application = {
          id._secret = config.sops.secrets.ocis_graph_application_id.path;
        };
        identity = {
          ldap = {
            bind_password._secret = config.sops.secrets.ocis_graph_identity_ldap_bind_password.path;
          };
        };

        service_account = {
          service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
          service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
        };
        idp = {
          ldap = {
            bind_password._secret = config.sops.secrets.ocis_graph_idp_ldap_bind_password.path;
          };
        };
        idm = {
          service_user_passwords = {
            admin_password._secret._secret =
              config.sops.secrets.ocis_graph_idm_service_user_admin_password.path;
            idm_password._secret = config.sops.secrets.ocis_graph_idm_service_user_idm_password.path;
            reva_password._secret = config.sops.secrets.ocis_graph_idm_service_user_reva_password.path;
            idp_password._secret = config.sops.secrets.ocis_graph_idm_service_user_idp_password.path;
          };
        };

        proxy = {
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };

        frontend = {
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };

        auth_basic = {
          auth_providers = {
            ldap = {
              bind_password._secret = config.sops.secrets.ocis_ldap_bind_password.path;
            };
          };
        };

        users = {
          drivers = {
            ldap = {
              bind_password._secret = config.sops.secrets.ocis_ldap_bind_password.path;
            };
          };
        };

        groups = {
          drivers = {
            ldap = {
              bind_password._secret = config.sops.secrets.ocis_ldap_bind_password.path;
            };
          };
        };

        ocm = {
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };
        thumbnails = {
          thumbnail = {
            transfer_secret._secret = config.sops.secrets.ocis.thumbnails_transfer_secret.path;
          };
        };
        search = {
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };

        settings = {
          service_account_ids = [ config.sops.secrets.ocis_service_account_id.path ];
        };
        storage_users = {
          mount_id._secret = config.sops.secrets.ocis.storage_users_mount_id.path;
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };

        notifications = {
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };
        gateway = {
          storage_registry = {
            storage_users_mount_id =
              config.sops.secrets.ocis.gateway_storage_registry_storage_users_mount_id.path;
          };
        };

        userlog = {
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };

        auth_service = {
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };

        clientlog = {
          service_account = {
            service_account_id._secret = config.sops.secrets.ocis_service_account_id.path;
            service_account_secret._secret = config.sops.secrets.ocis_service_account_secret.path;
          };
        };
      };
    };
  };
```

:nauseated_face: :vomiting_face: 

Why would anyone ever go through that exercise of converting from yaml->nix ? I just did it once for the sake of this example and never want to do it again.

Especially since 99% of people will be starting with values generated from `ocis init` (whether manually ran or via a generator we provide), the process of going from yaml ---(manually)--> nix to just then go again nix ---> yaml is unnecessary imo.

Give a choice of the three examples most sane people will choose the first and second one. Which means all the code required (and the effort to produce and maintain it) to support the third one (nix->yaml w/ secret substitution) will be in vain.

> (2.) is bit problematic, because there is no gradual override of values, but all-or-nothing. 

I think my example shows it *is* a problem?

Even the ocis docs seem to admit that the config yaml format is super verbose, which is why many env vars end up setting multiple yaml options (`OCIS_URL` for example).

I am now leaning to go back to what you had originally :laughing: :

* Just work with env vars, this avoids the yaml explosion
* Do not provide an automatic `services.ocis.generateInitialSecrets` option, this avoids the problem that led us down the road yaml explosion
* ...plus something to handle the `proxy.yaml` case.

I could write a simple script that runs `ocis init` and converts the output into an env var format the user could add to their config as an `environmentFile`, that would be relatively simple and still allow us to have provide an easier getting started path:

Example docs:
Getting started with the nixos OCIS module:

1. Generate your initial secrets

        ocis-nix-init > my-ocis-env

2. Encrypt it with the method of your choice (sops, agenix, etc)

3. Configure the module:

        services.ocis = {
          enable = true;
          environmentFile = config.sops.secrets.ocis-env.path;
          insecure = true; # (optional, default = false)
          settings = {
            SOME_OTHER_NON_SENSITIVE_ENV_VAR = "foobar";
          };
        };


What do you think?

> >  2. We add something like `services.ocis.configFiles` (`type = types.listOf types.path;`) that copies them for you.
> 
> I quite like 2 actually. We can have a service option to specify origin path for proxy.yaml and Nix can symlink it at runtime. The option docstring can have same warning about being world readable unless encrypted yadda yadda. I think that is good enough.

Yes I suppose the symlink munging can easily be done with `systemd.tmpfiles.rules` or a bash `ExecStartPre=` script.
