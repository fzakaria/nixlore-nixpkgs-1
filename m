From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [jupyter-notebook] regression: command mode keyboard shortcuts broke with jupyterlab-4.0.7
Date: Sun, 14 Jan 2024 09:00:30 +0000
Message-ID: <280539.c1890890551@nixpkgs.nixlore.dev>
In-Reply-To: <280539@nixpkgs.nixlore.dev>
References: <280539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280539#issuecomment-1890890551
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 2b4e2bf1883f00eb1217f1d7eff29916e93bc014 this still reproduces for me. @natsukium can I confirm that `j`/`k` and the `up`/`down` arrows function for you to move between cells?
```
nix-shell -p 'python311.withPackages (ps: with ps; [notebook])' -I nixpkgs=flake:nixpkgs/2b4e2bf1883f00eb1217f1d7eff29916e93bc014 --run "jupyter notebook"
```
* With a bump to abde03c6b3d19be0a69c57e5a1f475b03a09dd71 (master as of now), it still reproduces.
* Tested with firefox `121.0` with no extensions and chromium `120.0.6099.199` also with no extensions; same behaviour.
* I was wondering if this could be a state issue. I moved `$HOME/.jupyter` out of the way; but it still reproduces. My GUI settings are lost confirming that moving the state out of the way is having an effect. I don't know if there is some other state I should concern myself with.
* There are some things in the console, but last time I checked it was nothing new relative to a working version:

Click to expand console messages seen on chromium abde03c6b3d19be0a69c57e5a1f475b03a09dd71
```
remoteEntry.b2792fe643cae74ea824.js:1 Unsatisfied version 4.0.5 from _JUPYTERLAB.CORE_OUTPUT of shared singleton module @jupyterlab/application (required ^4.0.7)
c @ remoteEntry.b2792fe643cae74ea824.js:1
f @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
418 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
./extension @ remoteEntry.b2792fe643cae74ea824.js:1
n @ remoteEntry.b2792fe643cae74ea824.js:1
a @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
remoteEntry.b2792fe643cae74ea824.js:1 Unsatisfied version 4.0.5 from _JUPYTERLAB.CORE_OUTPUT of shared singleton module @jupyterlab/translation (required ^4.0.7)
c @ remoteEntry.b2792fe643cae74ea824.js:1
f @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
505 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
./extension @ remoteEntry.b2792fe643cae74ea824.js:1
n @ remoteEntry.b2792fe643cae74ea824.js:1
a @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
remoteEntry.b2792fe643cae74ea824.js:1 Unsatisfied version 6.0.5 from _JUPYTERLAB.CORE_OUTPUT of shared singleton module @jupyterlab/coreutils (required ^6.0.7)
c @ remoteEntry.b2792fe643cae74ea824.js:1
f @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
614 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
./extension @ remoteEntry.b2792fe643cae74ea824.js:1
n @ remoteEntry.b2792fe643cae74ea824.js:1
a @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
remoteEntry.b2792fe643cae74ea824.js:1 Unsatisfied version 4.0.5 from _JUPYTERLAB.CORE_OUTPUT of shared singleton module @jupyterlab/ui-components (required ^4.0.7)
c @ remoteEntry.b2792fe643cae74ea824.js:1
f @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
800 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
./extension @ remoteEntry.b2792fe643cae74ea824.js:1
n @ remoteEntry.b2792fe643cae74ea824.js:1
a @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
remoteEntry.b2792fe643cae74ea824.js:1 Unsatisfied version 4.1.5 from _JUPYTERLAB.CORE_OUTPUT of shared singleton module @jupyterlab/apputils (required ^4.1.7)
c @ remoteEntry.b2792fe643cae74ea824.js:1
f @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
861 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
./extension @ remoteEntry.b2792fe643cae74ea824.js:1
n @ remoteEntry.b2792fe643cae74ea824.js:1
a @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
remoteEntry.b2792fe643cae74ea824.js:1 Unsatisfied version 4.0.5 from _JUPYTERLAB.CORE_OUTPUT of shared singleton module @jupyterlab/rendermime (required ^4.0.7)
c @ remoteEntry.b2792fe643cae74ea824.js:1
f @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
981 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
h @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
403 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
./extension @ remoteEntry.b2792fe643cae74ea824.js:1
n @ remoteEntry.b2792fe643cae74ea824.js:1
a @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
remoteEntry.b2792fe643cae74ea824.js:1 No satisfying version (^4.0.7) of shared module @jupyterlab/docregistry found in shared scope default.
Available versions: 4.0.5 from _JUPYTERLAB.CORE_OUTPUT
c @ remoteEntry.b2792fe643cae74ea824.js:1
b @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
987 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
h @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
403 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
./extension @ remoteEntry.b2792fe643cae74ea824.js:1
n @ remoteEntry.b2792fe643cae74ea824.js:1
a @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
remoteEntry.b2792fe643cae74ea824.js:1 Unsatisfied version 4.0.5 from _JUPYTERLAB.CORE_OUTPUT of shared singleton module @jupyterlab/notebook (required ^4.0.7)
c @ remoteEntry.b2792fe643cae74ea824.js:1
f @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
408 @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.f.consumes @ remoteEntry.b2792fe643cae74ea824.js:1
(anonymous) @ remoteEntry.b2792fe643cae74ea824.js:1
x.e @ remoteEntry.b2792fe643cae74ea824.js:1
./extension @ remoteEntry.b2792fe643cae74ea824.js:1
n @ remoteEntry.b2792fe643cae74ea824.js:1
a @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
7819.bundle.js:1 Language pack 'en_GB' not installed!
fetch @ 7819.bundle.js:1
await in fetch (async)
activate @ 6815.bundle.js:1
await in activate (async)
(anonymous) @ 6731.bundle.js:1
Promise.then (async)
activatePlugin @ 6731.bundle.js:1
resolveOptionalService @ 6731.bundle.js:1
(anonymous) @ 6731.bundle.js:1
activatePlugin @ 6731.bundle.js:1
resolveOptionalService @ 6731.bundle.js:1
(anonymous) @ 6731.bundle.js:1
activatePlugin @ 6731.bundle.js:1
resolveRequiredService @ 6731.bundle.js:1
(anonymous) @ 6731.bundle.js:1
activatePlugin @ 6731.bundle.js:1
(anonymous) @ 6731.bundle.js:1
start @ 6731.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
5649.bundle.js:1 Menu entry for command 'filemenu:close-and-cleanup' is duplicated.
(anonymous) @ 5649.bundle.js:1
r @ 5649.bundle.js:1
(anonymous) @ 5649.bundle.js:1
t @ 5649.bundle.js:1
(anonymous) @ 5088.bundle.js:1
c @ 5088.bundle.js:1
fetch @ 5088.bundle.js:1
_transform @ 5649.bundle.js:1
load @ 5649.bundle.js:1
await in load (async)
e.loadSettingsMenu @ 5088.bundle.js:1
activate @ 5088.bundle.js:1
(anonymous) @ 6731.bundle.js:1
Promise.then (async)
activatePlugin @ 6731.bundle.js:1
resolveRequiredService @ 6731.bundle.js:1
(anonymous) @ 6731.bundle.js:1
activatePlugin @ 6731.bundle.js:1
(anonymous) @ 6731.bundle.js:1
start @ 6731.bundle.js:1
(anonymous) @ 880.bundle.js:1
load (async)
60880 @ 880.bundle.js:1
v @ bundle.js:1
Promise.then (async)
37559 @ bundle.js:1
v @ bundle.js:1
(anonymous) @ bundle.js:1
(anonymous) @ bundle.js:1
5649.bundle.js:1 Menu entry for command 'application:close' is duplicated.
```
</detail>
