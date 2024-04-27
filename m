From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuredatastudio: 1.45.0 -> 1.48.0
Date: Sat, 27 Apr 2024 15:21:52 +0000
Message-ID: <301280.r2026665940@nixpkgs.nixlore.dev>
In-Reply-To: <301280@nixpkgs.nixlore.dev>
References: <301280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301280#pullrequestreview-2026665940
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ results/azuredatastudio/azuredatastudio/bin/azuredatastudio
results/azuredatastudio/azuredatastudio/bin/../azuredatastudio: error while loading shared libraries: libgobject-2.0.so.0: cannot open shared object file: No such file or directory
```
I see a lot of dynamic linking errors:
```
$ fd --no-ignore --hidden -L . result* --type x -x bash -c 'ldd {} >&/dev/null && ( ldd {} | grep -q " not found"  ) && ( echo {} ; ldd {} | grep " not found" )'
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
	libX11.so.6 => not found
	libxkbfile.so.1 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
	libsecret-1.so.0 => not found
	libglib-2.0.so.0 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
	libkrb5.so.3 => not found
	libgssapi_krb5.so.2 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
	libsecret-1.so.0 => not found
	libglib-2.0.so.0 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
	libkrb5.so.3 => not found
	libgssapi_krb5.so.2 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/libGLESv2.so
	libX11.so.6 => not found
	libXext.so.6 => not found
	libxcb.so.1 => not found
results/azuredatastudio/azuredatastudio/azuredatastudio
	libgobject-2.0.so.0 => not found
	libglib-2.0.so.0 => not found
	libgio-2.0.so.0 => not found
	libnss3.so => not found
	libnssutil3.so => not found
	libsmime3.so => not found
	libnspr4.so => not found
	libatk-1.0.so.0 => not found
	libatk-bridge-2.0.so.0 => not found
	libdbus-1.so.3 => not found
	libdrm.so.2 => not found
	libgtk-3.so.0 => not found
	libpango-1.0.so.0 => not found
	libcairo.so.2 => not found
	libX11.so.6 => not found
	libXcomposite.so.1 => not found
	libXdamage.so.1 => not found
	libXext.so.6 => not found
	libXfixes.so.3 => not found
	libXrandr.so.2 => not found
	libgbm.so.1 => not found
	libexpat.so.1 => not found
	libxcb.so.1 => not found
	libxkbcommon.so.0 => not found
	libasound.so.2 => not found
	libatspi.so.0 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libSystem.IO.Compression.Native.so
	libz.so.1 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libmscordbi.so
	libstdc++.so.6 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/System.IO.Compression.Native.so
	libz.so.1 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/System.Native.so
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/System.Security.Cryptography.Native.OpenSsl.so
	libcrypto.so.10 => not found
	libssl.so.10 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/MicrosoftKustoServiceLayer
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/System.Net.Http.Native.so
	libcurl.so.4 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libcoreclr.so
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/MicrosoftSqlToolsServiceLayer_old
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/MicrosoftSqlToolsMigration
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libhostfxr.so
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/SqlToolsResourceProviderService_old
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/MicrosoftSqlToolsCredentials_old
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libmscordaccore.so
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libclrgc.so
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libclrjit.so
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libhostpolicy.so
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/createdump
	libstdc++.so.6 => not found
	libstdc++.so.6 => not found
results/azuredatastudio/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.11.1.1/libcoreclrtraceptprovider.so
	liblttng-ust.so.0 => not found
	libstdc++.so.6 => not found

```
