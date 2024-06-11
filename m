From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Tue, 11 Jun 2024 17:39:08 +0000
Message-ID: <312866.c2161292113@nixpkgs.nixlore.dev>
In-Reply-To: <312866@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#issuecomment-2161292113
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the late reply. I missed the notification. Regarding `netbox-documents`, could you please check again if it works in a real environment? If it does, I think we can leave the test disabled.

I'm using it on one of my systems, but it seams I did something different there.

I just deployed it to another netbox instance and got the following error:
![image](https://github.com/NixOS/nixpkgs/assets/26925347/dbb92631-7547-4eba-994e-e484e097b18e)

It can be fixed by running the `netbox-manage migrate` command. Which should actually run during netbox startup:
```
[root@netbox:~]# systemctl show netbox | grep ExecStartPre
ExecStartPre={ path=/nix/store/sd5q2qa5lh0212z9x89qrlkb32d0dzv7-unit-script-netbox-pre-start/bin/netbox-pre-start ; argv[]=/nix/store/sd5q2qa5lh0212z9x89qrlkb32d0dzv7-unit-script-netbox-pre-start/bin/netbox-pre-start ; ignore_errors=no ; start_time=[Tue 2024-06-11 19:34:11 CEST] ; stop_time=[Tue 2024-06-11 19:34:11 CEST] ; pid=427176 ; code=exited ; status=0 }

[root@netbox:~]# cat /nix/store/sd5q2qa5lh0212z9x89qrlkb32d0dzv7-unit-script-netbox-pre-start/bin/netbox-pre-start
#!/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash
set -e
# On the first run, or on upgrade / downgrade, run migrations and related.
# This mostly correspond to upstream NetBox's 'upgrade.sh' script.
versionFile="/var/lib/netbox/version"

if [[ -e "$versionFile" && "$(cat "$versionFile")" == "3.7.8" ]]; then
  exit 0
fi

/nix/store/83m60nf7dvg9cz5ls48ayi1k3vmgay4j-netbox-3.7.8/bin/netbox migrate
/nix/store/83m60nf7dvg9cz5ls48ayi1k3vmgay4j-netbox-3.7.8/bin/netbox trace_paths --no-input
/nix/store/83m60nf7dvg9cz5ls48ayi1k3vmgay4j-netbox-3.7.8/bin/netbox collectstatic --no-input
/nix/store/83m60nf7dvg9cz5ls48ayi1k3vmgay4j-netbox-3.7.8/bin/netbox remove_stale_contenttypes --no-input
/nix/store/83m60nf7dvg9cz5ls48ayi1k3vmgay4j-netbox-3.7.8/bin/netbox reindex --lazy
/nix/store/83m60nf7dvg9cz5ls48ayi1k3vmgay4j-netbox-3.7.8/bin/netbox clearsessions


echo "3.7.8" > "$versionFile"
```
```
[netbox@netbox]$ /nix/store/83m60nf7dvg9cz5ls48ayi1k3vmgay4j-netbox-3.7.8/bin/netbox migrate
Operations to perform:
  Apply all migrations: account, admin, auth, circuits, contenttypes, core, dcim, django_rq, extras, ipam, netbox_bgp, netbox_documents, sessions, social_django, taggit, tenancy, users, virtualization, vpn, wireless
Running migrations:
  Applying netbox_documents.0001_initial... OK
  Applying netbox_documents.0002_AddDeviceType... OK
  Applying netbox_documents.0003_alter_circuitdocument_options_and_more... OK
  Applying netbox_documents.0004_locationdocument... OK
  Applying netbox_documents.0005_alter_circuitdocument_external_url_and_more... OK
```

Any idea why this doesn't get executed?
