From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-branching: init at 1.2.1
Date: Fri, 11 Jul 2025 16:37:57 +0000
Message-ID: <382309.c3062973224@nixpkgs.nixlore.dev>
In-Reply-To: <382309@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309#issuecomment-3062973224
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't be able to test this today. Maybe tomorrow. If you would like to assist, test this plugin in a nixpkgs-unstable netbox instance. The following configuration should work (didn't test yet!):
```nix
{
  services.netbox = ''
    plugins = ps: [
      (ps.callPackage ./default.nix { })
    ];
    settings.PLUGINS = [
      # Note that netbox_branching MUST be the last plugin listed
      # (see https://github.com/netboxlabs/netbox-branching/blob/main/README.md)
      "netbox_branching"
    ];
    extraConfig = ''
      from netbox_branching.utilities import DynamicSchemaDict
  
      DATABASES = DynamicSchemaDict({
          'default': {
              'ENGINE': 'django.db.backends.postgresql',
              'NAME': 'netbox',               # Database name
              'USER': 'netbox',               # PostgreSQL username
              'PASSWORD': 'password',         # PostgreSQL password
              'HOST': 'localhost',            # Database server
              'PORT': '',                     # Database port (leave blank for default)
              'CONN_MAX_AGE': 300,            # Max database connection age
          }
      })
      
      DATABASE_ROUTERS = [
          'netbox_branching.database.BranchAwareRouter',
      ]
    '';
  };
}
