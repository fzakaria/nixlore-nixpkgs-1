From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx option defaultListen doesn't consider unix socket paths
Date: Sat, 04 Jan 2025 17:04:44 +0000
Message-ID: <370905.c2571356934@nixpkgs.nixlore.dev>
In-Reply-To: <370905@nixpkgs.nixlore.dev>
References: <370905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370905#issuecomment-2571356934
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is setting the listen configuration manually on each virtual host attribute set.
As mentioned above, the nginx configuration printer already handles an unset port correctly.

```nix
services.nginx = {
  enable = true;
  defaultListen = [
    { addr = "unix:/run/nginx/virtualhosts.sock"; port = null; ssl = true; }
  ];

  virtualHosts = 
    let
      defaultListen = {
        listen = [
          { addr = "unix:/run/nginx/virtualhosts.sock"; port = null; ssl = true; }
        ];
      };
    in
    {
    "default" = {
      default = true;
      rejectSSL = true;
      locations."/".return = "404";
    } // defaultListen;
  };
};
```
