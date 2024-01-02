From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban: unable to set options under [DEFAULT] jail
Date: Tue, 02 Jan 2024 11:52:03 +0000
Message-ID: <278260.c1873932295@nixpkgs.nixlore.dev>
In-Reply-To: <278260@nixpkgs.nixlore.dev>
References: <278260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278260#issuecomment-1873932295
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was wrong:

```

{
  Definition = {
    logtarget = "SYSLOG";
    socket = "/run/fail2ban/fail2ban.sock";
    pidfile = "/run/fail2ban/fail2ban.pid";
    dbfile = "/var/lib/fail2ban/fail2ban.sqlite3";
  };
}
```

This does make it possible to add:

```
{
  DEFAULT = {
    dbpurgeage = "2w";
  };
}
```
