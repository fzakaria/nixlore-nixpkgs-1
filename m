From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Wed, 22 Jan 2025 14:12:16 +0000
Message-ID: <375846.c2607356312@nixpkgs.nixlore.dev>
In-Reply-To: <375846@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#issuecomment-2607356312
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use : 

```
services.rundeck = {
  enable = true;
  serverHostname = "server.com";
  serverURL = "https://server.com";
  serverPort = 8081;
  adminPassword = "my_password";
  
  extraConfig = {
    "server.useForwardHeaders" = "true";
    "rundeck.security.authorization.preauthenticated.enabled" = "true";
  };
  
  database = {
    type = "mysql";
    host = "localhost";
    port = 3306;
    name = "rundeck";
    username = "rundeck";
    password = "my_password";
  };
  
  aclPolicies = {
    "rundeck-admin.aclpolicy" = ''
      description: Admin access for rundeck-admin group
      context:
        project: '.*'
      for:
        resource:
          - allow: '*'
        job:
          - allow: '*'
        node:
          - allow: '*'
      by:
        group: rundeck-admin
      ---
      description: Admin access for rundeck-admin group in application scope
      context:
        application: 'rundeck'
      for:
        resource:
          - allow: '*'
        project:
          - allow: '*'
      by:
        group: rundeck-admin
    '';
  };
};
```
