From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower-gui launches through CLI but fails to launch through .desktop file
Date: Thu, 11 Apr 2024 18:05:38 +0000
Message-ID: <303084.c2050233349@nixpkgs.nixlore.dev>
In-Reply-To: <303084@nixpkgs.nixlore.dev>
References: <303084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303084#issuecomment-2050233349
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar From the link you shared:

>  A boolean value specifying if D-Bus activation is supported for this application. If this key is missing, the default value is false. If the value is true then implementations should ignore the Exec key and send a D-Bus message to launch the application. See [D-Bus Activation](https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-1.1.html#dbus) for more information on how this works. **Applications should still include Exec= lines in their desktop files for compatibility with implementations that do not understand the DBusActivatable key.**

From https://developer-old.gnome.org/gio/stable/gapplication-tool.html

>  gapplication can be used to start applications that have DBusActivatable set to true in their .desktop files and can be used to send messages to already-running instances of other applications.

If I understand these correctly using `gapplication` is correct as it uses `DBusActivatable`.

However you mentioned that patching the absolute path to `gapplication` has its own issues.
Is there any other option?
