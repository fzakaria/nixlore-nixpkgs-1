From: "transgirllucy" <transgirllucy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: yaac
Date: Mon, 03 Mar 2025 15:57:11 +0000
Message-ID: <385705.c2694847840@nixpkgs.nixlore.dev>
In-Reply-To: <385705@nixpkgs.nixlore.dev>
References: <385705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385705#issuecomment-2694847840
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've got it working, the compiling part. havent tried the binary

but this is the diff file to make it working
```diff
diff --git a/RXTXcomm/pom.xml b/RXTXcomm/pom.xml
index 0950f44..6ff2e46 100644
--- a/RXTXcomm/pom.xml
+++ b/RXTXcomm/pom.xml
@@ -32,8 +32,8 @@
                 <artifactId>maven-compiler-plugin</artifactId>
                 <version>2.0.2</version>
                 <configuration>
-                    <source>1.7</source>
-                    <target>1.7</target>
+                    <source>1.8</source>
+                    <target>1.8</target>
                 </configuration>
             </plugin>
             <plugin>
diff --git a/addressdb/pom.xml b/addressdb/pom.xml
index 08341bb..478f989 100644
--- a/addressdb/pom.xml
+++ b/addressdb/pom.xml
@@ -31,6 +31,18 @@
             <version>${junit.version}</version>
             <scope>test</scope>
         </dependency>
+        <dependency>
+            <groupId>com.bbn</groupId>
+            <artifactId>openmap</artifactId>
+            <version>5.1.15</version>
+            <scope>compile</scope>
+        </dependency>
+        <dependency>
+            <groupId>javax.help</groupId>
+            <artifactId>javahelp</artifactId>
+            <version>2.0.02</version>
+            <scope>compile</scope>
+        </dependency>
     </dependencies>
     <build>
         <plugins>
diff --git a/addressdb/src/main/java/org/ka2ddo/yaac/addressdb/AddressDbProvider.java b/addressdb/src/main/java/org/ka2ddo/yaac/addressdb/AddressDbProvider.java
index 0707b9b..27b4066 100644
--- a/addressdb/src/main/java/org/ka2ddo/yaac/addressdb/AddressDbProvider.java
+++ b/addressdb/src/main/java/org/ka2ddo/yaac/addressdb/AddressDbProvider.java
@@ -18,6 +18,7 @@ package org.ka2ddo.yaac.addressdb;
  *  see <http://www.gnu.org/licenses/>.
  */

+import javax.help.HelpSet;
 import org.ka2ddo.util.NonshareableBufferedDataInputStream;
 import org.ka2ddo.util.StringUtil;
 import org.ka2ddo.yaac.YAAC;
@@ -44,7 +45,6 @@ import org.ka2ddo.yaac.pluginapi.AppendableURLClassLoader;
 import org.ka2ddo.yaac.pluginapi.Provider;
 import org.ka2ddo.yaac.util.Localizer;

-import javax.help.HelpSet;
 import java.awt.Window;
 import java.io.File;
 import java.io.FileInputStream;
@@ -397,10 +397,10 @@ public class AddressDbProvider extends DbConnectionProvider implements GTNInfoSr
      * online documentation.
      *
      * @return a JavaHelp HelpSet to merge if this Provider has one, or null for no additional
-     *         HelpSet
+     * HelpSet
      */
     @Override
-    public HelpSet getHelpSet() {
+    public  HelpSet getHelpSet() {
         return findHelpSet("AddressDBHelp", "org/ka2ddo/yaac");
     }

diff --git a/arednobjects/pom.xml b/arednobjects/pom.xml
index f82db49..f807e9e 100644
--- a/arednobjects/pom.xml
+++ b/arednobjects/pom.xml
@@ -23,6 +23,12 @@
             <version>${javax.help.version}</version>
             <scope>provided</scope>
         </dependency>
+        <dependency>
+            <groupId>com.bbn</groupId>
+            <artifactId>openmap</artifactId>
+            <version>5.1.15</version>
+            <scope>compile</scope>
+        </dependency>
     </dependencies>
     <build>
         <plugins>
diff --git a/bluetooth/pom.xml b/bluetooth/pom.xml
index eba7e60..8e75ab3 100644
--- a/bluetooth/pom.xml
+++ b/bluetooth/pom.xml
@@ -53,8 +53,8 @@
                 <artifactId>maven-compiler-plugin</artifactId>
                 <version>2.0.2</version>
                 <configuration>
-                    <source>1.7</source>
-                    <target>1.7</target>
+                    <source>1.8</source>
+                    <target>1.8</target>
                 </configuration>
             </plugin>
             <plugin>
diff --git a/bootstrap/pom.xml b/bootstrap/pom.xml
index c7d9ea7..e8f08d6 100644
--- a/bootstrap/pom.xml
+++ b/bootstrap/pom.xml
@@ -30,8 +30,8 @@
                 <artifactId>maven-compiler-plugin</artifactId>
                 <version>2.0.2</version>
                 <configuration>
-                    <source>1.7</source>
-                    <target>1.7</target>
+                    <source>1.8</source>
+                    <target>1.8</target>
                 </configuration>
             </plugin>
             <plugin>
diff --git a/cleaner/pom.xml b/cleaner/pom.xml
index c8adc5b..0b45690 100644
--- a/cleaner/pom.xml
+++ b/cleaner/pom.xml
@@ -17,8 +17,8 @@
                 <artifactId>maven-compiler-plugin</artifactId>
                 <version>2.0.2</version>
                 <configuration>
-                    <source>1.7</source>
-                    <target>1.7</target>
+                    <source>1.8</source>
+                    <target>1.8</target>
                 </configuration>
             </plugin>
             <plugin>
diff --git a/legacyrxtx/pom.xml b/legacyrxtx/pom.xml
index 101af1c..07a8a73 100644
--- a/legacyrxtx/pom.xml
+++ b/legacyrxtx/pom.xml
@@ -39,8 +39,8 @@
                 <artifactId>maven-compiler-plugin</artifactId>
                 <version>2.0.2</version>
                 <configuration>
-                    <source>1.7</source>
-                    <target>1.7</target>
+                    <source>1.8</source>
+                    <target>1.8</target>
                 </configuration>
             </plugin>
             <plugin>
diff --git a/smallscreen/pom.xml b/smallscreen/pom.xml
index 1074c91..b26e1e7 100644
--- a/smallscreen/pom.xml
+++ b/smallscreen/pom.xml
@@ -26,6 +26,12 @@
             <version>${openmap.version}</version>
             <scope>provided</scope>
         </dependency>
+        <dependency>
+            <groupId>javax.help</groupId>
+            <artifactId>javahelp</artifactId>
+            <version>2.0.02</version>
+            <scope>compile</scope>
+        </dependency>
     </dependencies>
     <build>
         <plugins>
diff --git a/smallscreen/src/main/java/org/ka2ddo/yaac/smallscreen/SmallScreenProvider.java b/smallscreen/src/main/java/org/ka2ddo/yaac/smallscreen/SmallScreenProvider.java
index 19c9fbb..85bbd71 100644
--- a/smallscreen/src/main/java/org/ka2ddo/yaac/smallscreen/SmallScreenProvider.java
+++ b/smallscreen/src/main/java/org/ka2ddo/yaac/smallscreen/SmallScreenProvider.java
@@ -19,6 +19,8 @@ package org.ka2ddo.yaac.smallscreen;
  *  see <http://www.gnu.org/licenses/>.
  */

+
+import javax.help.HelpSet;
 import org.ka2ddo.yaac.YAAC;
 import org.ka2ddo.yaac.bootstrap.FirstWindow;
 import org.ka2ddo.yaac.core.GuiIfc;
@@ -27,7 +29,6 @@ import org.ka2ddo.yaac.pluginapi.Provider;
 import org.ka2ddo.yaac.smallscreen.gui.SmallScreen;
 import org.ka2ddo.yaac.sound.SpeechMapGeneratorIfc;

-import javax.help.HelpSet;
 import java.lang.reflect.Constructor;
 import java.lang.reflect.Field;
 import java.text.MessageFormat;
diff --git a/test-lib/junit/junit/4.13.2/junit-4.13.2.pom b/test-lib/junit/junit/4.13.2/junit-4.13.2.pom
index 38be960..ece5672 100644
--- a/test-lib/junit/junit/4.13.2/junit-4.13.2.pom
+++ b/test-lib/junit/junit/4.13.2/junit-4.13.2.pom
@@ -603,7 +603,7 @@
                     <plugin>
                         <artifactId>maven-javadoc-plugin</artifactId>
                         <configuration>
-                            <source>1.7</source>
+                            <source>1.8</source>
                             <failOnError>false</failOnError>
                         </configuration>
                     </plugin>
@@ -622,7 +622,7 @@
                     <plugin>
                         <artifactId>maven-javadoc-plugin</artifactId>
                         <configuration>
-                            <source>1.7</source>
+                            <source>1.8</source>
                             <failOnError>false</failOnError>
                         </configuration>
                     </plugin>

```
