From: "FredeHoey" <FredeHoey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-cxx: init at 2.6.1
Date: Tue, 23 Dec 2025 17:26:54 +0000
Message-ID: <417589.c3687423874@nixpkgs.nixlore.dev>
In-Reply-To: <417589@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589#issuecomment-3687423874
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in addition to ideally. The maintenance overhead should be minimal and execution time is a non-issue as hydra builds everything for us.

Noted

> also, it looks like you'll need to run `nix fmt` on your definition

I saw that, which raises the question of how I would write that config
file without leading whitespace if it's formatted? I try to always
format my code, however, nix says that I cannot use tabs (which would
make the heredoc work), but also that I cannot move the content of the
heredoc all the way to the side
```
  checkPhase = ''
    # ...
    cat <<-EOF > $DBUS_CONFIG
!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-Bus Bus Configuration 1.0//EN"
  "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
<busconfig></busconfig>
    EOF
    dbus-daemon --address=DBUS_SESSION_BUS_ADDRESS --fork --config-file=$DBUS_CONFIG
    # ...
  '';
```
fails on format, but
```
  checkPhase = ''
    # ...
    cat <<-EOF > $DBUS_CONFIG
      !DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-Bus Bus Configuration 1.0//EN"
        "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
      <busconfig></busconfig>
    EOF
    dbus-daemon --address=DBUS_SESSION_BUS_ADDRESS --fork --config-file=$DBUS_CONFIG
    # ...
  '';
```
fails on test. Do you know if there is some helper function for writing xml to a file?
