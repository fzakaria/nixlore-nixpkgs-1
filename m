From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Tue, 02 Apr 2024 21:51:50 +0000
Message-ID: <277368.r1975133030@nixpkgs.nixlore.dev>
In-Reply-To: <277368@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#pullrequestreview-1975133030
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could successfully deploy this bridge with this moduie. the path to the registration file is somewhat nixos specific I think so it would be nice to indicate in the documentation of one of the options that you need this additional configuration:
```
  services.matrix-synapse = {                                                            
    settings.app_service_config_files = [                                                                              
    "/var/lib/mautrix-signal/signal-registration.yaml"                                   
  ];                                                                                     
  # ...                                                                                  
};                                                                                       
systemd.services.matrix-synapse.serviceConfig.SupplementaryGroups = [ "mautrix-signal" ];
};                                                                                       
```

Or include this configuration by default ?
