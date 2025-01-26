From: "jamesobutler" <jamesobutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Sun, 26 Jan 2025 22:23:00 +0000
Message-ID: <355116.c2614614589@nixpkgs.nixlore.dev>
In-Reply-To: <355116@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#issuecomment-2614614589
X-GitHub-Login: jamesobutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a different solution should be found(maybe we can configure the extension location

Per https://slicer.readthedocs.io/en/latest/user_guide/extensions_manager.html#extensions-settings, you can try setting the "Extensions installation path" setting.
![image](https://github.com/user-attachments/assets/d7b4ca55-9c34-4a73-aefa-ae2a78aeb42f)


> or figure out how to fix this upstream, since this is arguably a bug)

A reason why Slicer stores extensions in the application directory is to make Slicer fully portable by default. See https://github.com/Slicer/Slicer/commit/008f8b9571452334e1d7a55cd5a13ec074905963. There is technically a built option `Slicer_STORE_SETTINGS_IN_APPLICATION_HOME_DIR` that can be adjusted. Setting it off would allow for situations on Windows to install to a system location such as "C:/Program Files", but install extensions into a user writable space in %APPDATA%.
