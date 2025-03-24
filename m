From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Mon, 24 Mar 2025 16:53:40 +0000
Message-ID: <388939.rc2010577371@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2007497323@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2007497323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2010577371
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,530 @@
> [...]
> +            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +            CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +          };
> +        };
> +
> +        postal-web = serviceDefaults // {
> +          serviceConfig = serviceConfigDefaults // {
> +            ExecStart = "${pkgs.postal}/bin/postal web-server";

Ok thanks I got it, I did some testing and it doesn't work with the current wrapper(s). It could be related to a subprocess being created, I finally got it working this way:

```nix
postal-web = serviceDefaults // {
  path = with pkgs; [
    coreutils
    nodejs
  ];

  serviceConfig = serviceConfigDefaults // {
    Type = "notify";
    ExecStart = "${pkgs.postal.rubyEnv}/bin/bundle exec puma -C ${pkgs.postal}/share/postal/config/puma.rb";
    WorkingDirectory = "${pkgs.postal}/share/postal";
  };
};
```

I will try to find a cleaner/less redundant solution :)
