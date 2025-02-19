From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-hyperion: patch obs_frontend_get_global_config
Date: Wed, 19 Feb 2025 15:23:56 +0000
Message-ID: <383408.patch.897380107dfe@nixpkgs.nixlore.dev>
In-Reply-To: <383408@nixpkgs.nixlore.dev>
References: <383408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383408/commits/897380107dfeedf4f352565c3f808067b16c7f06
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-hyperion/check-state-changed.patch    | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/check-state-changed.patch b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/check-state-changed.patch
index 59bf7b4724b5..2b7ed42f471c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/check-state-changed.patch
+++ b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/check-state-changed.patch
@@ -1,13 +1,31 @@
 diff --git a/src/HyperionProperties.cpp b/src/HyperionProperties.cpp
-index b585702..3fd308c 100644
+index b585702..6db56b5 100644
 --- a/src/HyperionProperties.cpp
 +++ b/src/HyperionProperties.cpp
+@@ -20,7 +20,7 @@ HyperionProperties::HyperionProperties(QWidget *parent)
+ 	ui->setupUi(this);
+ 	this->setWindowFlags(this->windowFlags() & ~Qt::WindowContextHelpButtonHint);
+ 
+-	config_t* config = obs_frontend_get_global_config();
++	config_t* config = obs_frontend_get_user_config();
+ 	if (config_has_user_value(config, CONFIG_SECTION, OBS_SETTINGS_AUTOSTART))
+ 	{
+ 		bool autostart = config_get_bool(config, CONFIG_SECTION, OBS_SETTINGS_AUTOSTART);
 @@ -59,7 +59,7 @@ HyperionProperties::HyperionProperties(QWidget *parent)
  	signal_handler_connect(handler, "log", logger_message, this);
  
  	connect(ui->ButtonStart, &QPushButton::clicked, this, &HyperionProperties::saveSettings);
 -	connect(ui->AutoStart, &QCheckBox::stateChanged, this, &HyperionProperties::saveSettings);
-+	connect(ui->AutoStart, &QCheckBox::checkStateChanged, this, &HyperionProperties::saveSettings);
++  connect(ui->AutoStart, &QCheckBox::checkStateChanged, this, &HyperionProperties::saveSettings);
  
  	connect(ui->ButtonStart, &QPushButton::clicked, this, &HyperionProperties::onStart);
  	connect(ui->ButtonStop, &QPushButton::clicked, this, &HyperionProperties::onStop);
+@@ -106,7 +106,7 @@ void HyperionProperties::clearLog()
+ 
+ void HyperionProperties::saveSettings()
+ {
+-	config_t* config = obs_frontend_get_global_config();
++	config_t* config = obs_frontend_get_user_config();
+ 	if(config != nullptr)
+ 	{
+ 		bool autostart = ui->AutoStart->isChecked();
