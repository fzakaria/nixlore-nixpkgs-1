From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Tue, 14 Nov 2023 01:15:20 +0000
Message-ID: <266355.c1809386212@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1809386212
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it looks like it has similar behavior. In wsjtx it goes orange/red faster and with more delay while it's making decisions though. Same error message as before.

Built from hamlib from latest source including the most recent commit via this nix hack, I've been trying variations of building from source with different flags/libs before trying this latest git fetch so its a bit wild in there with extra things:

@relrod Once we get this sorted can we do something similar instead of using a tarball?
```
{ lib
, stdenv
, fetchgit
, autoconf
, automake
, libtool
, pkg-config
, swig
, perl
, python3
, ncurses
, tcl
, libxml2
, gd
, libusb1
, readline
, boost
, perlPackages
, xmlSupport ? true
, pythonBindings ? true
, tclBindings ? true
, perlBindings ? true
}:

stdenv.mkDerivation rec {
  pname = "hamlib";
  version = "4.5.5";

  src = fetchgit {
    url = "https://github.com/${pname}/${pname}.git";
    rev = "394cb4cbcf53971ac5f5e2ede0b0c488be989528";
    sha256 = "sha256-ZqbhkjNfeOTW7JgaTqv+C4gJ0icmnMDHfVyl4fqXeGg=";
  };

  preConfigure = ''
    ./bootstrap
  '';

  nativeBuildInputs = [
    autoconf
    automake
    libtool
    pkg-config
    swig
  ] ++ lib.optionals perlBindings [ perl ]
    ++ lib.optionals tclBindings [ tcl ]
    ++ lib.optionals perlBindings [ python3 ];  

  buildInputs = [
    readline
    ncurses
    gd
    libusb1
    boost
  ] ++ lib.optionals perlBindings [ perl perlPackages.ExtUtilsMakeMaker ]
    ++ lib.optionals tclBindings [ tcl ]
    ++ lib.optionals pythonBindings [ python3 ]
    ++ lib.optionals xmlSupport [ libxml2 ];
    

  configureFlags = lib.optionals perlBindings [ "--with-perl-binding" ]
    ++ lib.optionals tclBindings [ "--with-tcl-binding" "--with-tcl=${tcl}/lib/" ]
    ++ lib.optionals pythonBindings [ "--with-python-binding" ]
    ++ lib.optionals xmlSupport [ "--with-xml-support"];

  meta = with lib; {
    description = "Runtime library to control radio transceivers and receivers";
    longDescription = ''
    Hamlib provides a standardized programming interface that applications
    can use to send the appropriate commands to a radio.

    Also included in the package is a simple radio control program 'rigctl',
    which lets one control a radio transceiver or receiver, either from
    command line interface or in a text-oriented interactive interface.
    '';
    license = with licenses; [ gpl2Plus lgpl2Plus ];
    homepage = "https://hamlib.sourceforge.net";
    maintainers = with maintainers; [ relrod ];
    platforms = with platforms; unix;
  };
}

```
Once I had the hacked hamlib4 package from the latest I rebuilt wsjtx and launched from /result/bin

Here's the trace from flrig:
[trace-xml-latest.txt](https://github.com/NixOS/nixpkgs/files/13343442/trace-xml-latest.txt)

Error from wsjtx, the stack trace line callouts are different so it's for sure using the latest code. But essentially the same result.
```
Hamlib error: Content-length: 168

<?xml version="1.0"?>
<methodResponse><params><param>
	<value><array><data><value></value><value></value></data></array></value>
</param></params></methodResponse>

xml_parse2: value returned=''
xml_parse2: xml='<methodResponse><params><param>
	<value><array><data><value></value><value></value></data></array></value>
</param></params></methodResponse>
'
flrig_transaction: no value returned
     6:flrig.c(604):flrig_transaction returning(8) 
    5:flrig.c(1760):flrig_get_mode returning(8) 
   4:flrig.c(2080):flrig_set_split_freq_mode returning(8) 
  3:rig_set_split_freq_mode: elapsed=715ms
  3:rig.c(5131):rig_set_split_freq_mode returning(8) 
Protocol error
Protocol error
 while setting split TX frequency and mode

Timestamp: 2023-11-14T01:06:30.842Z
```
