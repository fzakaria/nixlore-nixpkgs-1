From: "sgrimee" <sgrimee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Librenms sql socket
Date: Wed, 05 Jun 2024 20:14:19 +0000
Message-ID: <315390.c2150886421@nixpkgs.nixlore.dev>
In-Reply-To: <315390@nixpkgs.nixlore.dev>
References: <315390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315390#issuecomment-2150886421
X-GitHub-Login: sgrimee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johannwagner are you using Services in LibreNMS? Did your install render graphs correctly with `rrdtool` or did you have to install it separately, and graphviz?

The way I understand it, when you want to use services, you need to use nagios plugins. These are installed by package `monitoring-plugins`. LibreNMS uses the config variable `nagios_plugins` to know where to find all the check_* plugins binaries. When they are not installed, or the config points to the wrong path, you do not see any services in the `check type` drop down, as per attached image.
https://github.com/NixOS/nixpkgs/assets/215011/4de4102c-1b87-426e-b04d-79b494336d71

The current librenms package sets the default value for `nagios_plugins` config entry to the path of the monitoring-plugin incorrectly in the `installPhase`.
Also, since it is not in `buildInputs`, the `monitoring-plugins` package may not be present when LibreNMS tries to access it. I may be wrong there, but in my experiments when I remove it from buildInputs it breaks the Services.

So I have included one commit to make sure the package is installed, and one commit to fix the path.
As there are several other packages in that case rrdtool, graphviz, ...  I have included them as well if they are referenced in the buildInputs.
