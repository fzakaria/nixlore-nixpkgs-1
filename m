From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 15:24:37 +0000
Message-ID: <288418.c1941775630@nixpkgs.nixlore.dev>
In-Reply-To: <288418@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418#issuecomment-1941775630
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear this will get extremely complex with lots of services needing edge case configurations. This would lead to a rather unpleasant mix of `serviceConfig` overrides with some `harden` attributes set.

As the scope of this option is extremely wide I would propose creating an RFC for discussing a proper design (before it becomes stable and much less easy to change) with considerations for already existing hardening options like `confinement`.

I don't want to go too much into said design discussion here but I think a better approach would be to have a `harden` option create a completely unpriviliged service by default with options (and presets) for the service to gain more priviliges. This is easier to extend by individual users accounting for special use cases a service module might not have considered and avoids `serviceConfig` pollution.
