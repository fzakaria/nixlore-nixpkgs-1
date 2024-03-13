From: "caplod" <caplod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PhotoPrism custom storagePath permissions
Date: Wed, 13 Mar 2024 10:07:50 +0000
Message-ID: <284552.c1994015501@nixpkgs.nixlore.dev>
In-Reply-To: <284552@nixpkgs.nixlore.dev>
References: <284552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284552#issuecomment-1994015501
X-GitHub-Login: caplod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking again I found that the photoprism service is running as a dynamic user. 
see https://0pointer.net/blog/dynamic-users-with-systemd.html

After overwriting the service like so it is working:

```
systemd.services.photoprism.serviceConfig = {
  DynamicUser = lib.mkForce false;
  User = lib.mkForce "myuser";
  Group = lib.mkForce "mygroup";
};

```
