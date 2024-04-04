From: "fpetry" <fpetry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Thu, 04 Apr 2024 14:49:43 +0000
Message-ID: <280767.c2037423699@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-2037423699
X-GitHub-Login: fpetry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I ltried and learned and got it to work with several Node-Red modules separately. But when I'm trying to use multiple nodes at once, I fail at linking both to the module path.

Coming from your example:

~~~
  systemd.tmpfiles.rules = [
    "L+ ${config.services.node-red.userDir}/node_modules 0755 ${config.services.node-red.user} ${config.services.node-red.group} - ${node-red-dashboard}/lib/node_modules"
  ];
~~~

I wanted it to link to the subfolders like that:

~~~
  systemd.tmpfiles.rules = [
    "L+ ${config.services.node-red.userDir}/node_modules/node-red-dashboard 0755 ${config.services.node-red.user} ${config.services.node-red.group} - ${node-red-dashboard}/lib/node_modules/node-red-dashboard"
  ];
~~~

Which results in

~~~
Detected unsafe path transition /var/lib/node-red/node_modules (owned by node-red) → / (owned by root) during canonicalization of var/lib/node-red/node_modules.
~~~

So either my thought of linking is wrong here, or I need to change the owner of the module in the store somehow...

I'm aware, that this is not strictly related to this issue,  but it can help to work around the problem and use Node-Red modules declaratively.

EDIT: I had to create the `${config.services.node-red.userDir}/node_modules/` folder manually. Now I'm looking into creating it with my configuration.
