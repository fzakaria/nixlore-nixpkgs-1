From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmlto: use docbook-xml-ns package XSD files (offline mode)
Date: Sun, 26 May 2024 10:33:41 +0000
Message-ID: <301631.c2132169659@nixpkgs.nixlore.dev>
In-Reply-To: <301631@nixpkgs.nixlore.dev>
References: <301631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301631#issuecomment-2132169659
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c1ae842f7c13b3cfcbccad6da0667e0674ec5cba ("xmlto: use docbook-xml-ns package XSD files (offline mode)"), the dbus-daemon man page is garbled:

Before:

```
OPTIONS
       The following options are supported:

       --config-file=FILE
           Use the given configuration file.

       --fork
           Force the message bus to fork and become a daemon, even if the
           configuration file does not specify that it should. In most contexts
           the configuration file already gets this right, though. This option
           is not supported on Windows.

       --nofork
           Force the message bus not to fork and become a daemon, even if the
           configuration file specifies that it should. On Windows, the
           dbus-daemon never forks, so this option is allowed but does nothing.
```

After:

```
OPTIONS
       The following options are supported:

         .PP --config-file=FILE

           Use the given configuration file.

             .RE
             .PP --fork

               Force the message bus to fork and become a daemon, even if the
               configuration file does not specify that it should. In most
               contexts the configuration file already gets this right, though.
               This option is not supported on Windows.

                 .RE
                 .PP --nofork

                       Force the message bus not to fork and become a daemon,
                   even if the configuration file specifies that it should. On
                   Windows, the dbus-daemon never forks, so this option is
                   allowed but does nothing.
```

Any ideas?
