From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Mon, 17 Nov 2025 05:13:13 +0000
Message-ID: <411771.rc2532723630@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2532723630
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,126 @@
> [...]
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Address to listen on. Empty string will listen on all interfaces.
> +      '';
> +    };
> +
> +    settings = mkOption {

I imagine one of the most used settings here (particularly due to NixOS' declarative nature) would be the provisioning settings, which seems to [require that you include the provisioned items as separate files](https://perses.dev/perses/docs/configuration/provisioning/). I think it would be a great improvement to the user experience if we could somehow abstract that away, and allow secret substitution over the provisioned items as well (especially considering data sources that require secrets for auth).

Some interface like this would be great I think:

```nix
services.perses.provisioning = {
  my-project = {
    kind = "Project";
    metadata.name = "my-project";
  };
  
  my-datasource = {
    kind = "Datasource";
    metadata = {
      name = "my-datasource";
      project = "my-project";
    };
    spec = {
      default = true;
      plugin = {
        kind = "PrometheusDatasource";
        spec.proxy = {
          kind = "HTTPProxy";
          spec = {
            url = "https://${config.services.prometheus.listenAddress}:${toString config.services.prometheus.port}";
            secret._secret = secret-file;
          };
        };
      };
    };
  };
  
  my-dashboard = {
    metadata = {
      name = "my-dashboard";
      project = "my-project";
    };
    spec = {
      datasources.my-prometheus = "my-prometheus";
      panels.panel1 = {
        kind = "Panel";
        spec = { ... };
      };
      layouts = [ ... ];
    };
  };
};
```

It would probably also be nice to run over all the generated files and check them with `percli lint` at buildtime.

Just to be clear, the service *is* functional without this, so I'm not blocking the PR on this. But I do think it would be a good thing to implement soon so people don't need to manage state through the API or hack up their own secret management solution. Feel free to mark as resolved if you're not interested.
