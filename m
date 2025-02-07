From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: switch to buildComposerProject2
Date: Fri, 07 Feb 2025 14:16:27 +0000
Message-ID: <380098.c2643058462@nixpkgs.nixlore.dev>
In-Reply-To: <380098@nixpkgs.nixlore.dev>
References: <380098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380098#issuecomment-2643058462
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run nix-build -A nixosTests.davis locally:
```
(finished: must succeed: curl -b /tmp/cookies --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/login -X POST -F _username=admin -F _password=nixos -F _csrf_token=9f8bced79c1454884ea96be48c4.mv2AxvQ9Xnr5o-r1zpmLK-8ZF9zs4JtbbxMJAL00Xjo.o4e2_55JBiqM25KwvurTdJgvcpjZk_IIFVpBaORdF3L5lOaxu1BsI8vhnQ -D headers, in 0.08 seconds)
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />
        <meta http-equiv="refresh" content="0;url='/dashboard'" />

        <title>Redirecting to /dashboard</title>
    </head>
    <body>
        Redirecting to <a href="/dashboard">/dashboard</a>.
    </body>
</html>
machine: must succeed: [[ $(grep -i 'location: ' headers | cut -d: -f2- | xargs echo) == /dashboard* ]]
(finished: must succeed: [[ $(grep -i 'location: ' headers | cut -d: -f2- | xargs echo) == /dashboard* ]], in 0.03 seconds)
(finished: subtest: login works, in 0.21 seconds)
(finished: run the VM test script, in 13.67 seconds)
test script finished in 13.71s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
/nix/store/g167vcfyl6gx64vi3alrn8nmchm41j6q-vm-test-run-davis
```
