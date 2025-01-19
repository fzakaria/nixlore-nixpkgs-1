From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Sun, 19 Jan 2025 18:36:11 +0000
Message-ID: <375029.c2600974155@nixpkgs.nixlore.dev>
In-Reply-To: <375029@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#issuecomment-2600974155
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suggest to enable it by default on x86-64 considering the almost universal prevalence of TPMs on x86-64 desktop systems.
>
> IMO that's a bit of a bold clame in general, and especially on Linux where we supposedly have an influx of disgruntled windows 10 users making the switch just because of that. Will it fail gracefully - or at least, with a helpful error message - on systems that do not have TPM ?

libsecret will by default rely on an external D-Bus service (`org.freedesktop.Secret`, as provided by gnome-keyring or KDE Wallet): <https://gitlab.gnome.org/GNOME/libsecret/-/blob/main/libsecret/secret-backend.c?ref_type=heads#L164>

The file backend can be used instead by setting the environment variable `SECRET_BACKEND` to `file`.

If the TPM is not available (I removed the necessary permissions from the TPM device node in this example), `secret-tool` will issue the following error message:
```
ERROR:tcti:src/tss2-tcti/tcti-device.c:455:Tss2_Tcti_Device_Init() Failed to open specified TCTI device file /dev/tpmrm0: Permission denied 
ERROR:tcti:src/tss2-tcti/tctildr-dl.c:159:tcti_from_file() Could not initialize TCTI file: libtss2-tcti-device.so.0 
ERROR:tcti:src/tss2-tcti/tcti-device.c:455:Tss2_Tcti_Device_Init() Failed to open specified TCTI device file /dev/tpm0: Permission denied 
ERROR:tcti:src/tss2-tcti/tctildr-dl.c:159:tcti_from_file() Could not initialize TCTI file: libtss2-tcti-device.so.0 
ERROR:tcti:src/tss2-tcti/tcti-device.c:455:Tss2_Tcti_Device_Init() Failed to open specified TCTI device file /dev/tcm0: No such file or directory 
ERROR:tcti:src/tss2-tcti/tctildr-dl.c:159:tcti_from_file() Could not initialize TCTI file: libtss2-tcti-device.so.0 
WARNING:tcti:src/util-io/io.c:262:socket_connect() Failed to connect to host 127.0.0.1, port 2321: errno 111: Connection refused 
ERROR:tcti:src/tss2-tcti/tcti-swtpm.c:617:Tss2_Tcti_Swtpm_Init() Cannot connect to swtpm TPM socket 
ERROR:tcti:src/tss2-tcti/tctildr-dl.c:159:tcti_from_file() Could not initialize TCTI file: libtss2-tcti-swtpm.so.0 
WARNING:tcti:src/util-io/io.c:262:socket_connect() Failed to connect to host 127.0.0.1, port 2321: errno 111: Connection refused 
ERROR:tcti:src/tss2-tcti/tctildr-dl.c:159:tcti_from_file() Could not initialize TCTI file: libtss2-tcti-mssim.so.0 
ERROR:tcti:src/tss2-tcti/tctildr-dl.c:273:tctildr_get_default() No standard TCTI could be loaded 
ERROR:tcti:src/tss2-tcti/tctildr.c:477:tctildr_init_context_data() Failed to instantiate TCTI 
secret-tool: Tss2_TctiLdr_Initialize: tcti:IO failure
```
The exact error presentation will of course depend on the application.
